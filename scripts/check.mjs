#!/usr/bin/env node
// Deterministic structural checks (run in CI on Linux, macOS, Windows).
import { read, ls, isDir, frontMatter, root } from './lib.mjs';
import { existsSync } from 'node:fs';
import { join } from 'node:path';

const fails = [];
const fail = (m) => fails.push(m);

for (const f of ls('schemas')) { try { JSON.parse(read(`schemas/${f}`)); } catch (e) { fail(`schemas/${f}: ${e.message}`); } }

const skill = read('SKILL.md');
const sfm = frontMatter(skill);
if (!sfm?.name || !sfm?.description) fail('SKILL.md: front matter needs name and description');
if (sfm && !/^[a-z0-9-]{1,64}$/.test(sfm.name ?? '')) fail('SKILL.md: name must be lowercase letters, digits, hyphens');
if (skill.split('\n').length > 500) fail('SKILL.md: over 500 lines, move detail to references/');

const agents = ls('agents').filter((f) => f.endsWith('.md'));
for (const f of agents) {
  const fm = frontMatter(read(`agents/${f}`));
  if (!fm?.name || !fm?.description) fail(`agents/${f}: front matter needs name and description`);
  else if (fm.name !== f.replace(/\.md$/, '')) fail(`agents/${f}: name must match filename`);
  if (!skill.includes(`\`${f.replace(/\.md$/, '')}\``)) fail(`agents/${f}: not referenced from SKILL.md`);
}

for (const m of skill.matchAll(/`((?:references|schemas|templates|agents|scripts)\/[^`<>*\s]+)`/g)) {
  if (!existsSync(join(root, m[1]))) fail(`SKILL.md references missing path ${m[1]}`);
}

for (const c of ls('evals').filter((c) => isDir(`evals/${c}`))) {
  for (const need of ['prompt.md', 'case.yaml']) if (!existsSync(join(root, 'evals', c, need))) fail(`evals/${c}: missing ${need}`);
  if (!ls(`evals/${c}/graders`).some((g) => g.endsWith('.md'))) fail(`evals/${c}: needs at least one grader`);
  if (existsSync(join(root, 'evals', c, 'case.yaml')) && !/^name:\s*\S+/m.test(read(`evals/${c}/case.yaml`))) fail(`evals/${c}: case.yaml needs name`);
}

if (fails.length) { console.error(fails.map((f) => `FAIL ${f}`).join('\n')); process.exit(1); }
console.log(`ok: SKILL.md, ${agents.length} agents, schemas, eval cases`);
