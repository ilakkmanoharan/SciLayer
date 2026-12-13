import Link from "next/link";
import { StatusBadge } from "@/components/status-badge";
import { AuthorAvatar } from "@/components/author-avatar";
import { PageShell } from "@/components/page-shell";
import {
  getArticleCollectionForSlug,
  getArticleCollectionIndex,
  groupAuthorArticlesByCollection,
} from "@/lib/article-catalog";
import { groupAuthorArticlesByProject } from "@/lib/article-projects";
import { getArticlesByAuthor, getAuthorByOrcid } from "@/lib/authors";
import { demoArticles } from "@/lib/demo-data";
import { pointValues } from "@/lib/points";

function formatPublishedDate(isoDate?: string) {
  if (!isoDate) {
    return "Date pending";
  }

  return new Date(`${isoDate}T00:00:00`).toLocaleDateString("en-US", {
    year: "numeric",
    month: "long",
    day: "numeric",
  });
}

export function generateStaticParams() {
  const orcids = new Set<string>();
  for (const article of demoArticles) {
    for (const author of article.authors) {
      orcids.add(author.orcid);
    }
  }
  return Array.from(orcids).map((orcid) => ({ orcid }));
}

export default async function AuthorPage({
  params,
}: {
  params: Promise<{ orcid: string }>;
}) {
  const { orcid } = await params;
  const authorProfile = getAuthorByOrcid(orcid);
  const authorArticles = getArticlesByAuthor(orcid);
  const showProjects = orcid === "0009-0008-8073-5416";
  const grouped = showProjects
    ? groupAuthorArticlesByProject(authorArticles).map(({ id, project, articles }) => ({
        id,
        name: project?.name,
        description: project?.description,
        repository: project?.repository,
        website: project?.website,
        articles,
      }))
    : groupAuthorArticlesByCollection(authorArticles).map(({ collection, articles }) => ({
        id: collection?.id ?? "other-articles",
        name: collection?.title,
        description: collection?.description,
        repository: undefined,
        website: undefined,
        articles,
      }));
  const points =
    authorArticles.length * pointValues.submitValidManuscript +
    authorArticles.filter((article) => article.status === "published_preprint").length *
      pointValues.publishPreprint;

  return (
    <PageShell
      eyebrow="Author profile"
      title={authorProfile?.name ?? "SciLayer author"}
      description={
        showProjects
          ? "Publications are grouped by project and listed newest first."
          : "Publications grouped by research program and sorted by publication date."
      }
    >
      <div className="grid gap-6 lg:grid-cols-[20rem_1fr]">
        <aside className="rounded-3xl border border-slate-200 bg-white p-6 shadow-sm lg:sticky lg:top-6 lg:self-start">
          <div className="flex items-center gap-4">
            <AuthorAvatar name={authorProfile?.name ?? "Author"} size="lg" />
            <div>
              <p className="text-lg font-black text-slate-950">{authorProfile?.name ?? "Unknown author"}</p>
              <Link
                href={`https://orcid.org/${orcid}`}
                className="mt-1 inline-block font-mono text-xs text-cyan-700 hover:underline"
                target="_blank"
                rel="noreferrer"
              >
                {orcid}
              </Link>
            </div>
          </div>
          <p className="mt-5 text-sm font-bold uppercase tracking-wide text-cyan-700">Affiliation</p>
          <p className="mt-2 text-slate-700">{authorProfile?.affiliation ?? "Pending profile sync"}</p>
          <p className="mt-5 text-sm font-bold uppercase tracking-wide text-cyan-700">Publications</p>
          <p className="mt-2 text-4xl font-black text-slate-950">{authorArticles.length}</p>
          <p className="mt-5 text-sm font-bold uppercase tracking-wide text-cyan-700">Points</p>
          <p className="mt-2 text-4xl font-black text-slate-950">{points}</p>
          <Link
            href="/authors"
            className="mt-6 inline-block text-sm font-bold text-cyan-700 hover:underline"
          >
            ← All authors
          </Link>
        </aside>

        <section className="grid gap-10">
          {showProjects && grouped.length > 1 ? (
            <nav aria-label="Publication projects" className="rounded-3xl border border-slate-200 bg-white p-6">
              <ul className="flex flex-wrap gap-x-5 gap-y-2">
                {grouped.map(({ id, name }) => (
                  <li key={id}>
                    <a href={`#${id}`} className="text-sm font-medium text-cyan-800 hover:underline">
                      {name ?? "Other articles"}
                    </a>
                  </li>
                ))}
              </ul>
            </nav>
          ) : null}
          {grouped.length ? (
            grouped.map(({ id, name, description, repository, website, articles }) => (
              <div key={id} id={id} className="scroll-mt-6">
                <div className="mb-5 border-b border-slate-200 pb-4">
                  <h2 className="text-2xl font-black text-slate-950">
                    {name ?? "Other articles"}
                  </h2>
                  {description ? (
                    <p className="mt-2 max-w-3xl text-sm leading-6 text-slate-600">
                      {description}
                    </p>
                  ) : null}
                  <div className="mt-2 flex flex-wrap items-center gap-x-4 gap-y-1 text-sm">
                    <p className="font-bold text-slate-500">
                      {articles.length} article{articles.length === 1 ? "" : "s"} · newest first
                    </p>
                    {repository ? (
                      <a href={repository.url} className="font-medium text-cyan-800 hover:underline">
                        {repository.private ? "GitHub papers (private)" : "GitHub papers"}
                      </a>
                    ) : null}
                    {website ? (
                      <a href={website} className="font-medium text-cyan-800 hover:underline">
                        Project site
                      </a>
                    ) : null}
                  </div>
                </div>
                <div className="grid gap-4">
                  {articles.map((article) => {
                    const phaseIndex =
                      getArticleCollectionForSlug(article.slug)?.id === "asra-phases"
                        ? getArticleCollectionIndex(article.slug)
                        : undefined;

                    return (
                      <article
                        key={article.slug}
                        className="rounded-3xl border border-slate-200 bg-white p-6 shadow-sm"
                      >
                        <div className="flex flex-wrap items-center gap-3">
                          <time
                            dateTime={article.publishedAt}
                            className="rounded-full bg-cyan-50 px-3 py-1 text-xs font-bold text-cyan-800"
                          >
                            {formatPublishedDate(article.publishedAt)}
                          </time>
                          {phaseIndex !== undefined ? (
                            <span className="rounded-full bg-slate-900 px-3 py-1 text-xs font-bold text-white">
                              Phase {phaseIndex + 1}
                            </span>
                          ) : null}
                          <StatusBadge status={article.status} />
                          <span className="text-sm text-slate-500">{article.articleType}</span>
                        </div>
                        <h3 className="mt-4 text-2xl font-black text-slate-950">
                          <Link href={`/articles/${article.slug}`}>{article.title}</Link>
                        </h3>
                        <p className="mt-3 leading-7 text-slate-600">{article.abstract}</p>
                      </article>
                    );
                  })}
                </div>
              </div>
            ))
          ) : (
            <div className="rounded-3xl border border-slate-200 bg-white p-6 shadow-sm">
              No articles found for this researcher yet.
            </div>
          )}
        </section>
      </div>
    </PageShell>
  );
}
