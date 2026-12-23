// Renders the social preview image (1200x630) and the phone-free résumé PDF with headless Chrome.
import { execFileSync } from 'node:child_process';
import { fileURLToPath, pathToFileURL } from 'node:url';
import { existsSync } from 'node:fs';
const chrome = ['C:/Program Files/Google/Chrome/Application/chrome.exe', '/usr/bin/google-chrome', '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'].find(existsSync);
if (!chrome) throw new Error('Chrome not found');
const t = (f) => pathToFileURL(fileURLToPath(new URL(`./templates/${f}`, import.meta.url))).href;
const out = (f) => fileURLToPath(new URL(`../public/${f}`, import.meta.url));
const common = ['--headless=new', '--disable-gpu', '--hide-scrollbars', '--force-device-scale-factor=1', '--virtual-time-budget=3000'];
execFileSync(chrome, [...common, `--screenshot=${out('og/og-default.png')}`, '--window-size=1200,630', t('og.html')], { stdio: 'inherit' });
execFileSync(chrome, [...common, `--screenshot=${out('og/og-high-ride-fastball.png')}`, '--window-size=1200,630', t('og-fastball.html')], { stdio: 'inherit' });
execFileSync(chrome, [...common, `--print-to-pdf=${out('Nathan_Grace_Resume.pdf')}`, '--no-pdf-header-footer', t('resume.html')], { stdio: 'inherit' });
console.log('og image and résumé PDF written');
