// Shared helpers. Node >= 18, no dependencies, same behavior on Windows, macOS and Linux.
import { readFileSync, readdirSync, existsSync, statSync } from 'node:fs';
import { join, dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

export const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
export const read = (p) => readFileSync(join(root, p), 'utf8').replace(/\r\n/g, '\n');
export const ls = (p) => (existsSync(join(root, p)) ? readdirSync(join(root, p)) : []);
export const isDir = (p) => existsSync(join(root, p)) && statSync(join(root, p)).isDirectory();

export function frontMatter(text) {
  const m = text.match(/^---\n([\s\S]*?)\n---\n/);
  if (!m) return null;
  const out = {};
  for (const line of m[1].split('\n')) {
    const kv = line.match(/^([A-Za-z_-]+):\s*(.*)$/);
    if (kv) out[kv[1]] = kv[2];
  }
  return out;
}

// Minimal JSON Schema subset: type, required, properties, items, enum. Enough for our schemas.
export function validate(data, schema, path = '$') {
  const errs = [];
  const t = Array.isArray(data) ? 'array' : data === null ? 'null' : typeof data;
  if (schema.type && schema.type !== t) return [`${path}: expected ${schema.type}, got ${t}`];
  if (schema.enum && !schema.enum.includes(data)) errs.push(`${path}: not in enum ${schema.enum}`);
  if (t === 'object') {
    for (const k of schema.required ?? []) if (!(k in data)) errs.push(`${path}: missing "${k}"`);
    for (const [k, s] of Object.entries(schema.properties ?? {})) if (k in data) errs.push(...validate(data[k], s, `${path}.${k}`));
  }
  if (t === 'array' && schema.items) data.forEach((d, i) => errs.push(...validate(d, schema.items, `${path}[${i}]`)));
  return errs;
}
