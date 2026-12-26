// Builds public/index.html from src/ with the CSS inlined, then writes the .gz files nginx serves (gzip_static).
import { execFileSync } from 'node:child_process';
import { readdirSync, readFileSync, writeFileSync } from 'node:fs';
import { gzipSync } from 'node:zlib';

const css = execFileSync('npx', ['@tailwindcss/cli', '-i', 'src/styles.css', '--minify'], { encoding: 'utf8' }).trim();
const html = readFileSync('src/index.html', 'utf8');
if (!html.includes('/* css */')) throw new Error('src/index.html has no /* css */ placeholder');
writeFileSync('public/index.html', html.replace('/* css */', () => css).replaceAll('__YEAR__', new Date().getFullYear()));

for (const name of readdirSync('public')) {
  if (/\.(html|txt|xml|svg)$/.test(name)) writeFileSync(`public/${name}.gz`, gzipSync(readFileSync(`public/${name}`), { level: 9 }));
}
console.log('built public/index.html');
