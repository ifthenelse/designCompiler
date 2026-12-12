import { addNote, removeNote, search } from './notes.js';
let notes = [];
const $ = id => document.getElementById(id);
function render() {
  $('list').innerHTML = '';
  for (const n of search(notes, $('q').value)) {
    const d = document.createElement('div');
    d.textContent = n.text;
    d.onclick = () => { notes = removeNote(notes, n.id); render(); };
    $('list').appendChild(d);
  }
}
$('add').onclick = () => { notes = addNote(notes, $('new').value); $('new').value = ''; render(); };
$('q').oninput = render;
