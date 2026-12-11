#!/usr/bin/env node
// Evaluation entry point.
//   node scripts/eval.mjs          deterministic tests (free, runs in CI on every OS)
//   node scripts/eval.mjs --llm    model-judged cases via `claude plugin eval` (needs Claude Code + API access, billed)
import { spawnSync } from 'node:child_process';
import { read, validate, ls, root } from './lib.mjs';

let failed = 0;
const t = (name, ok, detail = '') => { console.log(`${ok ? 'PASS' : 'FAIL'} ${name}${ok ? '' : ' - ' + detail}`); if (!ok) failed++; };

if (process.argv.includes('--llm')) {
  const r = spawnSync('claude', ['plugin', 'eval', '.', '--allow-tools', 'Write,Edit,Bash'], { cwd: root, stdio: 'inherit', shell: process.platform === 'win32' });
  process.exit(r.status ?? 1);
}

const schema = JSON.parse(read('schemas/visual-dna.schema.json'));
t('valid DNA fixture passes schema', validate(JSON.parse(read('tests/fixtures/dna-valid.json')), schema).length === 0);
const bad = validate(JSON.parse(read('tests/fixtures/dna-invalid.json')), schema);
t('invalid DNA fixture is rejected', bad.length >= 2, `got ${bad.length} errors`);

const triggers = JSON.parse(read('evals/triggers.json'));
t('trigger set has positives and negatives', triggers.some((x) => x.should_trigger) && triggers.some((x) => !x.should_trigger));
const cases = ls('evals').filter((c) => !c.includes('.'));
t('at least 5 eval cases', cases.length >= 5, `found ${cases.length}`);

process.exit(failed ? 1 : 0);
