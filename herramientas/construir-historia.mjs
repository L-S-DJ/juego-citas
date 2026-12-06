// Construye game/historia.json desde herramientas/historia-fuente/*.txt y valida.
// Formato: "# id | ilustracion [| siguiente]", "- narración", "HABLANTE: texto",
// "> texto | destino | dinero=-50 energia=-5 dia=1 lila=3", "// comentario".
import fs from 'node:fs'; import path from 'node:path'; import {fileURLToPath} from 'node:url';
const aqui = path.dirname(fileURLToPath(import.meta.url));
const dir = path.join(aqui, 'historia-fuente');
const salida = path.join(aqui, '..', 'game', 'historia.json');
const ILU = new Set(['callcenter','calle','cafe','casa','parque','antro','mercado','oficina','recamara','azotea','banco','transporte']);
const CHICAS = new Set(['lila','dalia','rosy','valeria','cami','beto']);
const escenas = {}; let cur = null; const errs = [];
for (const f of fs.readdirSync(dir).filter(x => x.endsWith('.txt')).sort()) {
  fs.readFileSync(path.join(dir, f), 'utf8').split(/\r?\n/).forEach((raw, i) => {
    const l = raw.trim(); const w = `${f}:${i+1}`;
    if (!l || l.startsWith('//')) return;
    if (l.startsWith('# ')) {
      const p = l.slice(2).split('|').map(s => s.trim());
      if (escenas[p[0]]) errs.push(`${w} id duplicado ${p[0]}`);
      if (!ILU.has(p[1])) errs.push(`${w} ilustracion invalida ${p[1]}`);
      cur = {ilustracion: p[1], lineas: []}; if (p[2]) cur.siguiente = p[2]; escenas[p[0]] = cur; return;
    }
    if (!cur) { errs.push(`${w} fuera de escena`); return; }
    if (l.startsWith('- ')) { cur.lineas.push({hablante: '', texto: l.slice(2).trim()}); return; }
    if (l.startsWith('> ')) {
      const p = l.slice(2).split('|').map(s => s.trim());
      const ef = {}; const af = {};
      for (const kv of (p[2] || '').split(/\s+/).filter(Boolean)) {
        const [k, v] = kv.split('='); const n = Number(v);
        if (Number.isNaN(n)) { errs.push(`${w} efecto malo ${kv}`); continue; }
        if (['dinero','energia','dia'].includes(k)) ef[k] = n;
        else if (CHICAS.has(k)) af[k] = n; else errs.push(`${w} clave desconocida ${k}`);
      }
      if (Object.keys(af).length) ef.afinidad = af;
      (cur.opciones ||= []).push({texto: p[0], siguiente: p[1], efectos: ef}); return;
    }
    const m = l.match(/^([A-ZÁÉÍÓÚÑ ]+):\s+(.*)$/);
    if (m) cur.lineas.push({hablante: m[1].trim(), texto: m[2].trim()}); else errs.push(`${w} linea no reconocida`);
  });
}
const ids = Object.keys(escenas); let palabras = 0, finales = [];
for (const id of ids) {
  const e = escenas[id];
  for (const ln of e.lineas) palabras += ln.texto.split(/\s+/).length;
  for (const o of e.opciones || []) { palabras += o.texto.split(/\s+/).length; if (!escenas[o.siguiente]) errs.push(`${id}: opcion -> ${o.siguiente} no existe`); }
  if (e.siguiente && !escenas[e.siguiente]) errs.push(`${id}: siguiente ${e.siguiente} no existe`);
  if (!e.opciones && !e.siguiente) finales.push(id);
  if (e.opciones && e.siguiente) errs.push(`${id}: opciones y siguiente a la vez`);
}
const vis = new Set(['d1_prologo']); const pila = ['d1_prologo'];
while (pila.length) { const e = escenas[pila.pop()]; if (!e) continue;
  for (const s of [e.siguiente, ...(e.opciones || []).map(o => o.siguiente)]) if (s && !vis.has(s)) { vis.add(s); pila.push(s); } }
for (const id of ids) if (!vis.has(id)) errs.push(`${id}: inalcanzable`);
for (const id of finales) if (!id.startsWith('final_')) errs.push(`${id}: termina sin ser final`);
fs.writeFileSync(salida, JSON.stringify({escenas}, null, 1));
console.log(`escenas=${ids.length} palabras=${palabras} finales=${finales.join(',')}`);
if (errs.length) { console.log('ERRORES:\n' + errs.join('\n')); process.exit(1); }
