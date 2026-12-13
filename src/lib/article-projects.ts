import projectData from "../../content/articles/projects.json";

type ArticleProject = {
  id: string;
  name: string;
  description?: string;
  repository?: { url: string; private?: boolean };
  website?: string;
};

const catalog: {
  projects: ArticleProject[];
  projectBySlug: Record<string, string>;
} = projectData;

const projectById = new Map(catalog.projects.map((project) => [project.id, project]));

export function getArticleProject(slug: string): ArticleProject | undefined {
  return projectById.get(catalog.projectBySlug[slug]);
}

export function groupAuthorArticlesByProject<T extends { slug: string }>(articles: T[]) {
  const byProject = new Map<string, T[]>();
  const unassigned: T[] = [];

  for (const article of articles) {
    const project = getArticleProject(article.slug);
    if (!project) {
      unassigned.push(article);
      continue;
    }
    const items = byProject.get(project.id) ?? [];
    items.push(article);
    byProject.set(project.id, items);
  }

  const groups = catalog.projects.flatMap((project) => {
    const items = byProject.get(project.id);
    return items ? [{ id: project.id, project, articles: items }] : [];
  });

  return [
    ...groups,
    ...(unassigned.length
      ? [{ id: "other-articles", project: null, articles: unassigned }]
      : []),
  ];
}
