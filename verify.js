const fs = require('node:fs');

const html = fs.readFileSync('index.html', 'utf8');
const refs = [...html.matchAll(/(?:src|href)="([^"]+)"/g)]
  .map((match) => match[1])
  .filter((ref) => !ref.startsWith('#'))
  .map((ref) => ref.split(/[?#]/)[0]);
const missingFiles = refs.filter((ref) => !fs.existsSync(ref));

const ids = new Set([...html.matchAll(/id="([^"]+)"/g)].map((match) => match[1]));
const missingAnchors = [...html.matchAll(/href="#([^"]+)"/g)]
  .map((match) => match[1])
  .filter((id) => !ids.has(id));

console.log({ missingFiles, missingAnchors });
if (missingFiles.length || missingAnchors.length) process.exitCode = 1;

