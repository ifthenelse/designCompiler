import test from 'node:test';
import assert from 'node:assert';
import { addNote, removeNote, search } from '../src/notes.js';
test('add ignores blank', () => assert.equal(addNote([], '  ').length, 0));
test('add then search', () => assert.equal(search(addNote([], 'Milk'), 'mil').length, 1));
test('remove', () => assert.equal(removeNote(addNote([], 'a'), 1).length, 0));
