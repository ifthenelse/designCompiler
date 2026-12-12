// Business logic: do not change the public API (addNote, removeNote, search).
export function addNote(notes, text) {
  if (!text.trim()) return notes;
  return [...notes, { id: notes.length + 1, text: text.trim() }];
}
export function removeNote(notes, id) { return notes.filter(n => n.id !== id); }
export function search(notes, q) { return notes.filter(n => n.text.toLowerCase().includes(q.toLowerCase())); }
