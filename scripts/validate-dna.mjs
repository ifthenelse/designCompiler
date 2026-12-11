#!/usr/bin/env node
// Usage: node scripts/validate-dna.mjs path/to/design-dna.json
import { readFileSync } from 'node:fs';
import { read, validate } from './lib.mjs';

const file = process.argv[2];
if (!file) { console.error('usage: validate-dna.mjs <design-dna.json>'); process.exit(2); }
const errs = validate(JSON.parse(readFileSync(file, 'utf8')), JSON.parse(read('schemas/visual-dna.schema.json')));
if (errs.length) { console.error(errs.join('\n')); process.exit(1); }
console.log('valid');
