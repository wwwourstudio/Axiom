import { mkdirSync, readFileSync, renameSync, writeFileSync, existsSync, readdirSync } from 'node:fs';
import { join } from 'node:path';
import type { Champion } from './candidates.ts';

const write = (file: string, value: unknown) => { writeFileSync(`${file}.tmp`, JSON.stringify(value, null, 2) + '\n'); renameSync(`${file}.tmp`, file); };
export const load = (dir: string): Champion => JSON.parse(readFileSync(join(dir, 'champion.json'), 'utf8'));
const versions = (dir: string) => join(dir, 'versions');
const next = (dir: string) => Math.max(load(dir).version, ...(existsSync(versions(dir)) ? readdirSync(versions(dir)).map((f) => parseInt(f, 10)).filter(Number.isFinite) : [])) + 1;

/** Keeps the outgoing champion, then installs the new one. */
export function promote(dir: string, modules: Champion['modules']): Champion {
  const old = load(dir);
  mkdirSync(versions(dir), { recursive: true });
  write(join(versions(dir), `${old.version}.json`), old);
  const champion = { version: next(dir), modules };
  write(join(dir, 'champion.json'), champion);
  return champion;
}
/** Restores a saved version. The current champion is kept too, so this can be undone. */
export function rollback(dir: string, to?: number): Champion {
  const saved = existsSync(versions(dir)) ? readdirSync(versions(dir)).map((f) => parseInt(f, 10)).filter(Number.isFinite).sort((a, b) => a - b) : [];
  const current = load(dir);
  const target = to ?? saved.filter((v) => v < current.version).at(-1);
  if (target === undefined || !saved.includes(target)) throw new Error(saved.length ? `No saved version ${target ?? 'before this one'}. Saved versions: ${saved.join(', ')}.` : 'There is no earlier version to restore.');
  const old = JSON.parse(readFileSync(join(versions(dir), `${target}.json`), 'utf8')) as Champion;
  write(join(versions(dir), `${current.version}.json`), current);
  write(join(dir, 'champion.json'), old);
  return old;
}
export const saveRun = (dir: string, id: string, record: unknown, notes: string): string => {
  const out = join(dir, 'runs', id);
  mkdirSync(out, { recursive: true });
  write(join(out, 'readout.json'), record);
  writeFileSync(join(out, 'NOTES.md'), notes);
  return out;
};
