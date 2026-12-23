// Copies the R pipeline's outputs into the site: chart meta/SVG/CSV for the build,
// downloadable files into public/. The R pipeline itself runs locally (sources are private).
import { cpSync, mkdirSync, readdirSync, copyFileSync, existsSync } from 'node:fs';
import { join } from 'node:path';

const out = new URL('../../analysis/output/', import.meta.url).pathname.replace(/^\/([A-Za-z]:)/, '$1');
const gen = new URL('../src/generated/', import.meta.url).pathname.replace(/^\/([A-Za-z]:)/, '$1');
const pub = new URL('../public/data/', import.meta.url).pathname.replace(/^\/([A-Za-z]:)/, '$1');
if (!existsSync(out)) { console.warn('analysis/output not found; using committed src/generated'); process.exit(0); }
mkdirSync(gen, { recursive: true }); mkdirSync(join(pub, 'charts'), { recursive: true }); mkdirSync(join(pub, 'tables'), { recursive: true });
cpSync(join(out, 'charts'), join(gen, 'charts'), { recursive: true });
cpSync(join(out, 'tables'), join(gen, 'tables'), { recursive: true });
for (const f of readdirSync(out)) if (f.endsWith('.json')) copyFileSync(join(out, f), join(gen, f));
for (const f of readdirSync(join(out, 'charts'))) if (f.endsWith('_full.svg')) copyFileSync(join(out, 'charts', f), join(pub, 'charts', f));
for (const f of readdirSync(join(out, 'tables'))) copyFileSync(join(out, 'tables', f), join(pub, 'tables', f));
cpSync(join(out, 'interactive'), join(pub, 'interactive'), { recursive: true });
console.log('synced analysis outputs');
