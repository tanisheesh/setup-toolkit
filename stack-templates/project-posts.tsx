// Copy to src/components/features/project-posts.tsx and render it on the homepage (final pass, Step 7).
// Keep only the sites with a real post. The links are in post.json in the posts folder.
const VIDEO = {
  src: "/{{REPO_NAME}}-demo.mp4",
  poster: "/{{REPO_NAME}}-demo.jpg",
  title: "{{VIDEO_TITLE}}",
  description: "{{WHAT_THE_VIDEO_SHOWS}}",
  uploaded: "{{YYYY-MM-DD}}",
} as const;

const POSTS = [
  { site: "DEV", href: "{{DEV_URL}}" },
  { site: "LinkedIn", href: "{{LINKEDIN_URL}}" },
  { site: "X", href: "{{X_URL}}" },
  { site: "Threads", href: "{{THREADS_URL}}" },
  { site: "Bluesky", href: "{{BLUESKY_URL}}" },
  { site: "Mastodon", href: "{{MASTODON_URL}}" },
  { site: "Reddit", href: "{{REDDIT_URL}}" },
] as const;

const SITE_URL = (process.env.NEXT_PUBLIC_APP_URL ?? "{{LIVE_URL}}").replace(/\/$/, "");

const JSON_LD = {
  "@context": "https://schema.org",
  "@type": "VideoObject",
  name: VIDEO.title,
  description: VIDEO.description,
  uploadDate: VIDEO.uploaded,
  contentUrl: `${SITE_URL}${VIDEO.src}`,
  thumbnailUrl: `${SITE_URL}${VIDEO.poster}`,
};

const HEADING = "text-xl font-semibold text-neutral-900 dark:text-neutral-100";

export function ProjectPosts() {
  return (
    <>
      <section id="video" aria-labelledby="video-title" className="mx-auto max-w-3xl px-6 py-10">
        <script
          type="application/ld+json"
          dangerouslySetInnerHTML={{ __html: JSON.stringify(JSON_LD).replace(/</g, "\\u003c") }}
        />
        <h2 id="video-title" className={HEADING}>
          {VIDEO.title}
        </h2>
        <p className="mt-2 text-sm leading-6 text-neutral-600 dark:text-neutral-400">
          {VIDEO.description}
        </p>
        <video
          controls
          playsInline
          preload="none"
          poster={VIDEO.poster}
          aria-label={VIDEO.title}
          className="mt-4 aspect-video w-full rounded-md border border-neutral-200 dark:border-neutral-800"
        >
          <source src={VIDEO.src} type="video/mp4" />
        </video>
      </section>
      <section id="posts" aria-labelledby="posts-title" className="mx-auto max-w-3xl px-6 py-10">
        <h2 id="posts-title" className={HEADING}>
          Posts about this project
        </h2>
        <ul className="mt-4 flex flex-wrap gap-x-5 gap-y-2 text-sm">
          {POSTS.map(({ site, href }) => (
            <li key={site}>
              <a
                href={href}
                className="font-medium text-neutral-900 underline underline-offset-4 dark:text-neutral-100"
              >
                Read it on {site}
              </a>
            </li>
          ))}
        </ul>
      </section>
    </>
  );
}
