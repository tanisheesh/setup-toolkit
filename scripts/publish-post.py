# ╔══════════════════════════════════════════════════════════════════════╗
# ║  TANISH'S SETUP TOOLKIT · tanisheesh.in                              ║
# ║  One post file → DEV, Bluesky, Mastodon, LinkedIn, Threads, Reddit.  ║
# ╚══════════════════════════════════════════════════════════════════════╝
#
# /// script
# requires-python = ">=3.11"
# dependencies = []
# ///
"""Post a finished project to DEV, Bluesky, Mastodon, LinkedIn, Threads and Reddit.

Run it inside the target repo. Only uv is needed. The files stay out of the repo, in
`Downloads/Social Media Posts/<repo folder>/`: post.md, the picture, one text file per site and
post.json with the links of the sent posts. Set POSTS_DIR to use another place.

  uv run <TOOLKIT>/scripts/publish-post.py preview               # shows and saves every text, no network
  uv run <TOOLKIT>/scripts/publish-post.py post --confirm <CODE>  # public at once

`preview` prints the code. It changes with every edit, so only the text that was read can go out.
The first three have a free API of their own. The other three go through bundle.social, whose free
plan allows 20 posts a month. X is posted by hand: its API charges for every post with a link.
The script never writes text itself.
"""

from __future__ import annotations

import argparse
import datetime
import hashlib
import json
import os
import re
import sys
import time
import urllib.error
import urllib.request
import uuid
from collections.abc import Callable
from dataclasses import dataclass
from pathlib import Path
from typing import Any

DEVTO = os.environ.get("DEVTO_URL", "https://dev.to").rstrip("/")
BLUESKY = os.environ.get("BLUESKY_URL", "https://bsky.social").rstrip("/")
BUNDLE = os.environ.get("BUNDLE_SOCIAL_URL", "https://api.bundle.social").rstrip("/") + "/api/v1"
KEYS = {
    "devto": ["DEVTO_API_KEY"],
    "bluesky": ["BLUESKY_HANDLE", "BLUESKY_APP_PASSWORD"],
    "mastodon": ["MASTODON_URL", "MASTODON_ACCESS_TOKEN"],
    "linkedin": ["BUNDLE_SOCIAL_API_KEY"],
    "threads": ["BUNDLE_SOCIAL_API_KEY"],
    "reddit": ["BUNDLE_SOCIAL_API_KEY"],
}
# Their rules ask for a note when AI helped. The other sites have no such rule for text.
NEEDS_AI_NOTE = {"devto", "mastodon"}
POSTS = Path(os.environ.get("POSTS_DIR") or Path.home() / "Downloads" / "Social Media Posts")
LINK = re.compile(r"https?://[^\s<>]*[^\s<>.,;:!?)]")
IMAGE_TYPES = {".png": "image/png", ".jpg": "image/jpeg", ".jpeg": "image/jpeg"}


@dataclass(frozen=True)
class Post:
    title: str
    tags: list[str]
    short: str
    long: str
    article: str
    ai: str
    image: Path | None
    alt: str
    cover: str
    reddit: str
    hashtags: list[str]
    topic: str

    @property
    def linkedin(self) -> str:
        return self.with_hashtags(self.long, 5)

    @property
    def x(self) -> str:
        return self.short if self.x_reply else self.with_hashtags(self.short, 2)

    @property
    def x_reply(self) -> str:
        """The two hashtags, when the post has no room for them. X counts every link as 23 characters."""
        fits = len(LINK.sub("x" * 23, self.with_hashtags(self.short, 2))) <= 280
        return "" if fits else self.with_hashtags("", 2)

    def with_hashtags(self, text: str, most: int) -> str:
        return "\n\n".join([text, " ".join(f"#{tag}" for tag in self.hashtags[:most])]).strip()

    @property
    def short_with_note(self) -> str:
        return self.with_note(self.short)

    @property
    def article_with_note(self) -> str:
        return self.with_note(self.article)

    def with_note(self, text: str) -> str:
        return text if self.ai in {"", "none"} else f"{text}\n\n{self.ai}"

    @property
    def code(self) -> str:
        """Changes with any edit of the text, the settings or the picture."""
        parts = [self.title, *self.tags, self.short, self.long, self.article, self.ai, self.alt, self.cover, self.reddit]
        parts += [*self.hashtags, self.topic]
        digest = hashlib.sha256("\0".join(parts).encode())
        if self.image:
            digest.update(self.image.read_bytes())
        return digest.hexdigest()[:8]


def fail(message: str) -> None:
    raise SystemExit(f"error: {message}")


def read_post(path: Path) -> Post:
    if not path.exists():
        fail(f"{path} does not exist. Start from social-template/post.md in the toolkit")
    text = path.read_text(encoding="utf-8").replace("\r\n", "\n")
    if "{{" in text or "TODO" in text:
        fail("the post still has a placeholder or a TODO")
    head = re.match(r"---\n(.*?)\n---\n", text, re.DOTALL)
    if not head:
        fail("the post needs a settings block between two '---' lines at the top")
        raise AssertionError
    meta = {}
    for line in head[1].splitlines():
        key, _, value = line.partition(":")
        meta[key.strip()] = value.strip()
    parts = re.split(r"(?m)^## (Short|Long|Article)\s*$", text[head.end() :])
    sections = {name: body.strip() for name, body in zip(parts[1::2], parts[2::2], strict=True)}
    image = path.parent / meta["image"] if meta.get("image") else None  # an absolute path stays as it is
    post = Post(
        title=meta.get("title", ""),
        tags=[tag.strip() for tag in meta.get("tags", "").split(",") if tag.strip()],
        short=sections.get("Short", ""),
        long=sections.get("Long", ""),
        article=sections.get("Article") or sections.get("Long", ""),
        ai=meta.get("ai", ""),
        image=image,
        alt=meta.get("alt", ""),
        cover=meta.get("cover", ""),
        reddit=meta.get("reddit", ""),
        hashtags=[tag.strip().lstrip("#") for tag in meta.get("hashtags", "").split(",") if tag.strip()],
        topic=meta.get("topic", ""),
    )
    problems = check(post)
    if problems:
        fail("fix the post first:\n  - " + "\n  - ".join(problems))
    return post


def check(post: Post) -> list[str]:
    mastodon = len(LINK.sub("x" * 23, post.short_with_note))  # Mastodon and X count every link as 23
    x = len(LINK.sub("x" * 23, post.x))
    rules = [
        (not post.title, "'title' is empty"),
        (not post.short or not post.long, "the sections '## Short' and '## Long' are both needed"),
        (len(post.short) > 300, f"Short has {len(post.short)} characters, Bluesky allows 300"),
        (mastodon > 500, f"Short plus the AI note has {mastodon} characters, Mastodon allows 500"),
        (x > 280, f"Short has {x} characters with short links, X allows 280"),
        (len(post.linkedin) > 3000, f"Long plus hashtags has {len(post.linkedin)} characters, LinkedIn allows 3000"),
        (not LINK.search(post.short) or not LINK.search(post.long), "Short and Long both need a link"),
        (bool(re.search(r"\*\*|\]\(|^#", post.long, re.MULTILINE)), "Long must be plain text, LinkedIn shows Markdown as it is"),
        (len(post.tags) > 4, "DEV allows 4 tags"),
        (len(post.hashtags) > 5, "use 3 to 5 hashtags, more looks like spam"),
        (any(not tag.isalnum() or tag.isdigit() for tag in post.hashtags), "a hashtag has only letters and digits, like MachineLearning"),
        (len(post.topic) > 50 or bool(re.search(r"[.&#]", post.topic)), "the Threads topic has up to 50 characters, without . & or #"),
        (len(post.title) > 300, "the title is over 300 characters, the limit of Reddit"),
        (bool(post.reddit) and not re.fullmatch(r"[ur]/[\w-]+", post.reddit), "'reddit' has to look like u/name or r/name"),
        (any(not tag.isalnum() for tag in post.tags), "DEV tags have only letters and digits"),
    ]
    if post.image:
        rules += [
            (not post.image.exists(), f"the picture {post.image} does not exist"),
            (post.image.suffix.lower() not in IMAGE_TYPES, "the picture has to be a PNG or JPEG"),
            (post.image.exists() and post.image.stat().st_size > 1_000_000, "the picture is over 1 MB, too big for Bluesky"),
            (not post.alt, "'alt' is empty. Describe the picture for people who cannot see it"),
            (len(post.alt) > 200, f"'alt' has {len(post.alt)} characters, Threads allows 200"),
        ]
    return [message for broken, message in rules if broken]


def request(method: str, url: str, data: Any = None, headers: dict[str, str] | None = None) -> Any:
    body = data if isinstance(data, bytes) or data is None else json.dumps(data).encode()
    call = urllib.request.Request(url, data=body, method=method)
    for key, value in {"Content-Type": "application/json", "User-Agent": "setup-toolkit", **(headers or {})}.items():
        call.add_header(key, value)
    try:
        with urllib.request.urlopen(call, timeout=60) as response:
            return json.loads(response.read() or b"null")
    except urllib.error.HTTPError as error:
        raise RuntimeError(f"HTTP {error.code}: {error.read().decode(errors='replace')[:300]}") from error
    except OSError as error:  # no connection, a timeout, or no answer
        raise RuntimeError(f"{error}. Look at the site before you try again, the post may be live") from error


def post_devto(post: Post) -> str:
    article: dict[str, Any] = {
        "title": post.title,
        "body_markdown": post.article_with_note,
        "published": True,
        "tags": post.tags,
    }
    if post.cover:
        article["main_image"] = post.cover
    headers = {"api-key": os.environ["DEVTO_API_KEY"], "Accept": "application/vnd.forem.api-v1+json"}
    return str(request("POST", f"{DEVTO}/api/articles", {"article": article}, headers)["url"])


def link_facets(text: str) -> list[dict[str, Any]]:
    """Bluesky shows a link only where a facet marks its position, counted in UTF-8 bytes."""
    return [
        {
            "index": {"byteStart": len(text[: m.start()].encode()), "byteEnd": len(text[: m.end()].encode())},
            "features": [{"$type": "app.bsky.richtext.facet#link", "uri": m[0]}],
        }
        for m in LINK.finditer(text)
    ]


def post_bluesky(post: Post) -> str:
    login = {"identifier": os.environ["BLUESKY_HANDLE"], "password": os.environ["BLUESKY_APP_PASSWORD"]}
    session = request("POST", f"{BLUESKY}/xrpc/com.atproto.server.createSession", login)
    auth = {"Authorization": f"Bearer {session['accessJwt']}"}
    now = datetime.datetime.now(datetime.UTC).isoformat(timespec="milliseconds").replace("+00:00", "Z")
    record: dict[str, Any] = {
        "$type": "app.bsky.feed.post",
        "text": post.short,
        "createdAt": now,
        "langs": ["en"],
        "facets": link_facets(post.short),
    }
    if post.image:
        data = post.image.read_bytes()
        kind = {"Content-Type": IMAGE_TYPES[post.image.suffix.lower()]}
        blob = request("POST", f"{BLUESKY}/xrpc/com.atproto.repo.uploadBlob", data, auth | kind)["blob"]
        picture: dict[str, Any] = {"image": blob, "alt": post.alt}
        if post.image.suffix.lower() == ".png":  # width and height sit at a fixed place in a PNG
            size = [int.from_bytes(data[16:20], "big"), int.from_bytes(data[20:24], "big")]
            picture["aspectRatio"] = {"width": size[0], "height": size[1]}
        record["embed"] = {"$type": "app.bsky.embed.images", "images": [picture]}
    body = {"repo": session["did"], "collection": "app.bsky.feed.post", "record": record}
    created = request("POST", f"{BLUESKY}/xrpc/com.atproto.repo.createRecord", body, auth)
    return f"https://bsky.app/profile/{session['handle']}/post/{created['uri'].rsplit('/', 1)[1]}"


def post_mastodon(post: Post) -> str:
    base = os.environ["MASTODON_URL"].rstrip("/")
    auth = {"Authorization": f"Bearer {os.environ['MASTODON_ACCESS_TOKEN']}"}
    status: dict[str, Any] = {"status": post.short_with_note, "visibility": "public", "language": "en"}
    if post.image:
        media = upload_mastodon(base, auth, post.image, post.alt)
        status["media_ids"] = [media]
    # The same key twice within an hour returns the first post instead of a second one.
    return str(request("POST", f"{base}/api/v1/statuses", status, auth | {"Idempotency-Key": post.code})["url"])


def upload(url: str, auth: dict[str, str], field: tuple[str, str], image: Path) -> Any:
    """Send one text field and the picture as a form."""
    mark = uuid.uuid4().hex
    kind = IMAGE_TYPES[image.suffix.lower()]
    body = (
        f'--{mark}\r\nContent-Disposition: form-data; name="{field[0]}"\r\n\r\n{field[1]}\r\n'
        f'--{mark}\r\nContent-Disposition: form-data; name="file"; filename="image{image.suffix.lower()}"\r\n'
        f"Content-Type: {kind}\r\n\r\n"
    ).encode()
    body += image.read_bytes() + f"\r\n--{mark}--\r\n".encode()
    form = {"Content-Type": f"multipart/form-data; boundary={mark}"}
    return request("POST", url, body, auth | form)


def upload_mastodon(base: str, auth: dict[str, str], image: Path, alt: str) -> str:
    media = upload(f"{base}/api/v2/media", auth, ("description", alt), image)
    for _ in range(15):  # the server may still be working on the picture
        if media.get("url"):
            return str(media["id"])
        time.sleep(2)
        media = request("GET", f"{base}/api/v1/media/{media['id']}", None, auth)
    raise RuntimeError("the picture was not ready after 30 seconds. Nothing was posted")


def post_bundle(site: str, post: Post, text: dict[str, str], picture: bool = True) -> str:
    """LinkedIn, Threads and Reddit through bundle.social."""
    auth = {"x-api-key": os.environ["BUNDLE_SOCIAL_API_KEY"].strip()}
    # The key is the same on every try, so a second run picks up the first post instead of making another.
    reference = f"{post.code}-{site.lower()}"
    found = find_bundle(reference, auth)
    if found and found["status"] == "ERROR":
        found = request("POST", f"{BUNDLE}/post/{found['id']}/retry", {}, auth)
    if not found:
        team = bundle_team(site, auth)
        data: dict[str, Any] = dict(text)
        if picture and post.image:
            media = upload(f"{BUNDLE}/upload/", auth, ("teamId", team), post.image)["id"]
            data |= {"uploadIds": [media], "mediaItems": [{"uploadId": media, "altText": post.alt}]}
        body = {
            "teamId": team,
            "title": post.title,
            "referenceKey": reference,
            "postDate": datetime.datetime.now(datetime.UTC).isoformat(timespec="milliseconds").replace("+00:00", "Z"),
            "status": "SCHEDULED",
            "socialAccountTypes": [site],
            "data": {site: data},
        }
        try:
            found = request("POST", f"{BUNDLE}/post/", body, auth)
        except RuntimeError as error:
            # Without an answer the post may still exist. Look before calling it a failure.
            found = None if str(error).startswith("HTTP") else find_bundle(reference, auth)
            if not found:
                raise
    for _ in range(45):
        try:
            state = request("GET", f"{BUNDLE}/post/{found['id']}", None, auth)
        except RuntimeError as error:
            if str(error).startswith("HTTP 4"):
                raise
            time.sleep(4)  # a slow answer says nothing about the post itself
            continue
        if state["status"] == "POSTED":
            return str(((state.get("externalData") or {}).get(site) or {}).get("permalink") or "posted, no link given")
        if state["status"] == "ERROR":
            raise RuntimeError((state.get("errors") or {}).get(site) or state.get("error") or "no reason given")
        time.sleep(4)
    raise RuntimeError("still not published after 3 minutes. Run the same command again to look once more")


def find_bundle(reference: str, auth: dict[str, str]) -> Any:
    try:
        return request("GET", f"{BUNDLE}/post/reference-key/{reference}", None, auth)
    except RuntimeError as error:
        if str(error).startswith("HTTP 404"):
            return None
        raise


def bundle_team(site: str, auth: dict[str, str]) -> str:
    for team in request("GET", f"{BUNDLE}/team", None, auth)["items"]:
        for account in team.get("socialAccounts", []):
            if account["type"] == site and not account.get("deletedAt"):
                if site == "LINKEDIN" and not str(account["externalId"]).startswith("urn:li:person:"):
                    raise RuntimeError("bundle.social is set to a company page. Choose the personal profile there")
                return str(team["id"])
    raise RuntimeError(f"no {site.title()} account is connected at bundle.social")


def post_reddit(post: Post) -> str:
    # A text post: Reddit shows either a picture or a body with links, and the links matter more.
    return post_bundle("REDDIT", post, {"sr": post.reddit, "text": post.title, "description": post.long}, picture=False)


SEND: dict[str, Callable[[Post], str]] = {
    "devto": post_devto,
    "bluesky": post_bluesky,
    "mastodon": post_mastodon,
    "linkedin": lambda post: post_bundle("LINKEDIN", post, {"text": post.linkedin}),
    "threads": lambda post: post_bundle("THREADS", post, {"text": post.short} | ({"topicTag": post.topic} if post.topic else {})),
    "reddit": post_reddit,
}


def preview(post: Post, folder: Path) -> None:
    """Print every text and save it next to the post file. Only post.md is ever sent."""
    picture = f"\n[picture: {post.image}]" if post.image else ""
    show = {
        "DEV": f"{post.title}\n[tags: {', '.join(post.tags) or 'none'}]\n\n{post.article_with_note}",
        "Bluesky": post.short + picture,
        "Mastodon": post.short_with_note + picture,
        "LinkedIn": post.linkedin + picture,
        "Threads": post.short + picture,
    }
    if post.reddit:
        show[f"Reddit, {post.reddit}"] = f"{post.title}\n\n{post.long}"
    show["X (paste it yourself)"] = post.x + picture
    (folder / "x-reply.txt").unlink(missing_ok=True)
    if post.x_reply:
        show["X-reply (paste it as the first comment under the X post)"] = post.x_reply
    for name, text in show.items():
        print(f"━━━ {name} ━━━\n{text}\n")
        file = "dev.md" if name == "DEV" else f"{name.split()[0].strip(',').lower()}.txt"
        (folder / file).write_text(text.removesuffix(picture) + "\n", encoding="utf-8", newline="\n")
    print(f"Threads topic: {post.topic or 'none'}")
    if not post.hashtags or not post.topic:
        print("'hashtags' or 'topic' is empty: LinkedIn, X and Threads show the post to fewer people without them.")
    print(f"Saved in {folder}. To change a text, edit post.md and run preview again.")
    if not post.ai:
        print("'ai' is empty, so DEV and Mastodon are left out: their rules ask for a note when AI helped.")
        print("Fill it in, or write 'none' if no AI was used. Otherwise choose the other sites with --to.\n")
    print("Nothing is public yet. The author reads the texts above, then run:")
    print(f"  post --confirm {post.code}")


def send(post: Post, targets: list[str], confirm: str, state_path: Path) -> None:
    if confirm != post.code:
        fail("--confirm does not match the current text. Run 'preview' and read it again")
    state = json.loads(state_path.read_text(encoding="utf-8")) if state_path.exists() else {}
    for name in [name for name in targets if name in state]:
        print(f"{name}: already posted, {state[name]}")
    targets = [name for name in targets if name not in state]
    if "reddit" in targets and not post.reddit:
        print("reddit: left out, 'reddit' is empty in the post file")
        targets.remove("reddit")
    # Check every key before the first post, so that a missing one does not leave half a launch.
    missing = [key for name in targets for key in KEYS[name] if not os.environ.get(key, "").strip()]
    if missing:
        fail(f"not set: {', '.join(missing)}. Load <TOOLKIT>/.env in the same command, or choose sites with --to")
    if "bluesky" in targets and not re.fullmatch(r"\w{4}(-\w{4}){3}", os.environ["BLUESKY_APP_PASSWORD"].strip()):
        fail("BLUESKY_APP_PASSWORD is not an app password (xxxx-xxxx-xxxx-xxxx). Never use the account password")
    unnamed = NEEDS_AI_NOTE & set(targets) if not post.ai else set()
    if unnamed:
        fail(f"'ai' is empty, but the rules of {', '.join(sorted(unnamed))} ask how AI was used. Fill it in or use --to")
    failed = False
    for name in targets:
        try:
            state[name] = SEND[name](post)
        except RuntimeError as error:
            failed = True
            print(f"{name}: FAILED, {error}")
            continue
        state_path.write_text(json.dumps(state, indent=2) + "\n", encoding="utf-8", newline="\n")
        print(f"{name}: {state[name]}")
    if failed:
        raise SystemExit(1)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("command", choices=["preview", "post"])
    parser.add_argument("--file", type=Path, default=POSTS / Path.cwd().name / "post.md", help="links of sent posts go to the same name with .json")
    parser.add_argument("--to", default=",".join(SEND), help="sites to post to, separated by commas")
    parser.add_argument("--confirm", default="", metavar="CODE")
    args = parser.parse_args()
    targets = [name.strip() for name in args.to.split(",")]
    if set(targets) - set(SEND):
        fail(f"--to knows only {', '.join(SEND)}")
    post = read_post(args.file)
    if args.command == "preview":
        preview(post, args.file.parent)
    else:
        send(post, targets, args.confirm, args.file.with_suffix(".json"))


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")  # type: ignore[union-attr]
    main()

# ──────────────────────────────────────────────────────────────────────────
#  Tanish Poddar
#  Website   https://tanisheesh.in
#  LinkedIn  https://linkedin.com/in/tanisheesh
#  GitHub    https://github.com/tanisheesh
#  Email     hi@tanisheesh.in
# ──────────────────────────────────────────────────────────────────────────
