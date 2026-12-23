// Build-time access to the R pipeline outputs synced into src/generated/.
import { readFileSync, existsSync } from 'node:fs';
import { join } from 'node:path';

const GEN = join(process.cwd(), 'src', 'generated') + '/';

export interface ChartMeta {
  name: string; project: string; headline: string; subtitle: string; alt: string;
  source: string; accessed: string; table: string | null; interactive: string | null;
}

export function chart(name: string) {
  const meta = JSON.parse(readFileSync(`${GEN}charts/${name}.json`, 'utf8')) as ChartMeta;
  const svg = readFileSync(`${GEN}charts/${name}.svg`, 'utf8');
  const rows = typeof meta.table === 'string' && existsSync(`${GEN}tables/${meta.table}`) ? parseCsv(readFileSync(`${GEN}tables/${meta.table}`, 'utf8')) : [];
  return { meta, svg, rows };
}

export function findings<T = any>(project: string): T {
  return JSON.parse(readFileSync(`${GEN}findings_${project}.json`, 'utf8'));
}
export function validation(): any { return JSON.parse(readFileSync(`${GEN}validation.json`, 'utf8')); }

export function parseCsv(text: string): string[][] {
  const rows: string[][] = []; let row: string[] = []; let cur = ''; let q = false;
  for (let i = 0; i < text.length; i++) {
    const c = text[i];
    if (q) { if (c === '"' && text[i + 1] === '"') { cur += '"'; i++; } else if (c === '"') q = false; else cur += c; }
    else if (c === '"') q = true;
    else if (c === ',') { row.push(cur); cur = ''; }
    else if (c === '\n' || c === '\r') { if (c === '\r' && text[i + 1] === '\n') i++; row.push(cur); rows.push(row); row = []; cur = ''; }
    else cur += c;
  }
  if (cur || row.length) { row.push(cur); rows.push(row); }
  return rows.filter((r) => r.length > 1 || r[0] !== '');
}

// formatting
export const pct = (x: number, d = 1) => `${(x * 100).toFixed(d)}%`;
export const rate = (x: number, d = 3) => x.toFixed(d).replace(/^0(?=\.)/, '').replace(/^-0(?=\.)/, '−');
export const num = (x: number, d = 2) => x.toFixed(d).replace(/^-/, '−');
export const signed = (x: number, d = 1) => (x >= 0 ? '+' : '−') + Math.abs(x).toFixed(d);
export const shortConf = (c: string) =>
  c.replace(/ Conference$/, '').replace('Southwestern Athletic Conf.', 'SWAC').replace('Ivy Group', 'Ivy League');
