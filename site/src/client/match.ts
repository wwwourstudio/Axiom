/** Picks the run whose keywords best match the visitor's words, or null when none do. */
export function matchRun(text: string, runs: { id: string; keywords: string[] }[]): string | null {
  const words = new Set(text.toLowerCase().match(/[a-z]+/g) ?? []);
  let best: string | null = null, top = 0;
  for (const r of runs) {
    const score = r.keywords.filter((k) => words.has(k)).length;
    if (score > top) { top = score; best = r.id; }
  }
  return best;
}
