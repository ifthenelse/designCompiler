#!/usr/bin/env node
// Install into Claude Code's user directory on any OS. Usage: node scripts/install.mjs [--copy]
// Symlinks need privileges on Windows, so a junction is used there; --copy always works.
import { cpSync, mkdirSync, rmSync, symlinkSync, existsSync } from 'node:fs';
import { homedir, platform } from 'node:os';
import { join } from 'node:path';
import { root } from './lib.mjs';

const copy = process.argv.includes('--copy');
const dest = join(homedir(), '.claude', 'skills', 'design-compiler');
mkdirSync(join(homedir(), '.claude', 'skills'), { recursive: true });
if (existsSync(dest)) rmSync(dest, { recursive: true, force: true });
if (copy) cpSync(root, dest, { recursive: true, filter: (s) => !/[\\/](\.git|node_modules)([\\/]|$)/.test(s) });
else symlinkSync(root, dest, platform() === 'win32' ? 'junction' : 'dir');
console.log(`installed ${copy ? 'copy' : 'link'}: ${dest}`);
