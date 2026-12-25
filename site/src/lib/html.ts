/** Escaping template tag. Interpolated strings are escaped; Html values and arrays of them are not. */
export class Html {
  readonly value: string;
  constructor(value: string) { this.value = value; }
  toString(): string { return this.value; }
}
type Part = Html | string | number | false | null | undefined | Part[];
const escape = (s: string) =>
  s.replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
const render = (p: Part): string =>
  Array.isArray(p) ? p.map(render).join('')
  : p instanceof Html ? p.value
  : p === false || p === null || p === undefined ? ''
  : escape(String(p));
export const html = (strings: TemplateStringsArray, ...parts: Part[]): Html =>
  new Html(strings.reduce((out, s, i) => out + s + (i < parts.length ? render(parts[i]) : ''), ''));
export const raw = (s: string): Html => new Html(s);
export const num = (n: number, digits?: number): string =>
  n.toLocaleString('en-US', digits === undefined ? {} : { minimumFractionDigits: digits, maximumFractionDigits: digits });
