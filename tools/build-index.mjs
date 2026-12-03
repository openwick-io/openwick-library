#!/usr/bin/env node
// Builds index.json from the metadata headers of scripts/**/*.star. No dependencies.
//   node tools/build-index.mjs          write index.json
//   node tools/build-index.mjs --check  fail if index.json is missing or out of date (CI)
import { createHash } from 'node:crypto';
import { readFileSync, readdirSync, writeFileSync, existsSync } from 'node:fs';
import { join, relative } from 'node:path';

const ROOT = new URL('..', import.meta.url).pathname;
const KINDS = ['indicator', 'strategy'];
const CATEGORIES = ['trend', 'mean-reversion', 'momentum', 'breakout', 'volatility', 'volume', 'oscillators',
  'overlays', 'scalping', 'swing'];
const REQUIRED = ['name', 'kind', 'category', 'version', 'author', 'license', 'description'];
const MAX_BYTES = 64 * 1024;

function files(dir) {
  return readdirSync(dir, { withFileTypes: true }).flatMap((e) =>
    e.isDirectory() ? files(join(dir, e.name)) : e.name.endsWith('.star') ? [join(dir, e.name)] : []);
}

function parse(path) {
  const src = readFileSync(path, 'utf8');
  const rel = relative(ROOT, path);
  const fail = (m) => { throw new Error(`${rel}: ${m}`); };
  if (Buffer.byteLength(src) > MAX_BYTES) fail('larger than 64 KiB');
  if (/\bload\s*\(/.test(src)) fail('load() is not allowed');
  const meta = {};
  for (const line of src.split('\n')) {
    const m = /^#\s*([a-z_]+):\s*(.*)$/.exec(line);
    if (!m) break; // header = leading "# key: value" lines
    meta[m[1]] = m[2].trim();
  }
  for (const k of REQUIRED) if (!meta[k]) fail(`missing header "# ${k}: ..."`);
  if (!KINDS.includes(meta.kind)) fail(`kind must be one of ${KINDS.join(', ')}`);
  if (!CATEGORIES.includes(meta.category)) fail(`category must be one of ${CATEGORIES.join(', ')}`);
  if (!/^\d+\.\d+\.\d+$/.test(meta.version)) fail('version must be semver like 1.0.0');
  const id = rel.split('/').pop().replace(/\.star$/, '');
  if (!/^[a-z0-9][a-z0-9-]{1,60}$/.test(id)) fail('file name must be lowercase-kebab-case');
  const params = [];
  for (const m of src.matchAll(/\bparam\(\s*"([A-Za-z_][A-Za-z0-9_]*)"\s*,\s*([^)]+?)\s*\)/g)) {
    if (params.some((p) => p.name === m[1])) continue;
    const raw = m[2];
    const value = raw === 'True' ? true : raw === 'False' ? false : /^-?\d+(\.\d+)?$/.test(raw) ? Number(raw)
      : /^".*"$/.test(raw) ? raw.slice(1, -1) : raw;
    params.push({ name: m[1], default: value, type: raw.includes('.') && typeof value === 'number' ? 'float' : typeof value === 'number' ? 'int' : typeof value });
  }
  return {
    id, name: meta.name, kind: meta.kind, category: meta.category,
    tags: (meta.tags ?? '').split(',').map((t) => t.trim()).filter(Boolean),
    version: meta.version, author: meta.author, license: meta.license, description: meta.description,
    path: rel, sha256: createHash('sha256').update(src).digest('hex'), bytes: Buffer.byteLength(src), params,
  };
}

const scripts = files(join(ROOT, 'scripts')).map(parse).sort((a, b) => a.kind.localeCompare(b.kind) || a.name.localeCompare(b.name));
const ids = new Set();
for (const s of scripts) { if (ids.has(s.id)) throw new Error(`duplicate id ${s.id}`); ids.add(s.id); }
const out = JSON.stringify({ format: 1, scripts }, null, 2) + '\n';
const target = join(ROOT, 'index.json');
if (process.argv.includes('--check')) {
  if (!existsSync(target) || readFileSync(target, 'utf8') !== out) {
    console.error('index.json is out of date: run `node tools/build-index.mjs` and commit it');
    process.exit(1);
  }
  console.log(`index.json ok (${scripts.length} scripts)`);
} else {
  writeFileSync(target, out);
  console.log(`wrote index.json (${scripts.length} scripts)`);
}
