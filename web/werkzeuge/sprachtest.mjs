import fs from 'node:fs';
// Prüft die Sprachregeln von QM Fragen (web/index.html) ohne Browser und ohne SAP.
// Aufruf im Ordner web:  node werkzeuge/sprachtest.mjs            alle Prüfungen
//                        node werkzeuge/sprachtest.mjs "Frage"    zeigt, wie eine Frage verstanden wird
const src = fs.readFileSync(new URL('../index.html', import.meta.url), 'utf8');
const block = src.slice(src.indexOf('/* === Sprachregeln: Anfang'), src.indexOf('/* === Sprachregeln: Ende === */'));
const interpret = new Function(block + '; return interpret;')();
const now = new Date(2026, 11, 29);
const show = (t) => { const r = interpret(t, now); return r.ok ? { kind: r.kind, key: r.key, parts: r.parts.map((p) => p.join(': ')), q: JSON.stringify(r.q), unknown: r.unknown, ignored: r.ignored } : { fehler: r.msg, unknown: r.unknown }; };
const F = process.argv.slice(2);
if (F.length) { for (const t of F) console.log(t, '\n', JSON.stringify(show(t), null, 1)); process.exit(0); }
let bad = 0;
const T = (t, check, label) => { const r = interpret(t, now); let ok = false; try { ok = !!check(r); } catch (e) { ok = false; } if (!ok) { bad++; console.log('FEHLER:', t, '\n   ', JSON.stringify(show(t))); } };
const filt = (r, f, op, v, a) => r.q.filt.some((x) => x.f === f && x.op === op && (v === undefined || x.v === v) && (a === undefined || x.a === a));
const cols = (r) => r.q.cols.map((c) => (c.agg ? c.agg + '(' + c.f + ')' : c.a + '.' + c.f)).join(',');
T('Rückweisungen Werk 1010 im letzten Quartal nach Lieferant', (r) => r.key === 've' && r.kind === 'group' && filt(r, 'VBEWERTUNG', 'EQ', 'R') && filt(r, 'WERK', 'EQ', '1010', 'T2') && filt(r, 'VDATUM', 'GE', '20260701') && filt(r, 'VDATUM', 'LE', '20260930') && cols(r) === 'T2.LIFNR,T9.NAME1,COUNTD(PRUEFLOS)' && !r.unknown.length);
T('Wie viele Prüflose gab es 2025?', (r) => r.key === 'los' && r.kind === 'count' && filt(r, 'ENSTEHDAT', 'GE', '20250101') && filt(r, 'ENSTEHDAT', 'LE', '20251231') && !r.unknown.length);
T('Prüflose pro Monat', (r) => r.kind === 'time' && r.unit === 'monat' && cols(r) === 'T1.ENSTEHDAT,COUNT()');
T('Prüflose nach Prüfart', (r) => r.kind === 'group' && cols(r) === 'T1.ART,COUNT()');
T('offene Prüflose Werk 2010', (r) => r.kind === 'list' && filt(r, 'STAT35', 'EMPTY') && filt(r, 'WERK', 'EQ', '2010') && !r.q.filt.some((x) => x.f === 'ENSTEHDAT'));
T('Zeige alle offenen Meldungen', (r) => r.key === 'meld' && r.kind === 'list' && filt(r, 'QMDAB', 'EMPTY') && filt(r, 'QMTYP', 'EQ', '02', 'T2') && !r.unknown.length);
T('Wie viele Meldungen sind offen?', (r) => r.key === 'meld' && r.kind === 'count' && filt(r, 'QMDAB', 'EMPTY'));
T('Überfällige Maßnahmen', (r) => r.key === 'mass' && filt(r, 'PETER', 'LT', '20261229') && filt(r, 'ERLDAT', 'EMPTY'));
T('offene Maßnahmen je Maßnahmengruppe', (r) => r.key === 'mass' && r.kind === 'group' && cols(r) === 'T1.MNGRP,COUNT()');
T('Top 5 Fehlerarten seit Januar', (r) => r.key === 'fehler' && r.kind === 'group' && r.q.maxrows === 5 && cols(r) === 'T1.FEGRP,T1.FECOD,COUNT()' && filt(r, 'ERDAT', 'GE', '20260101', 'T2'));
T('Häufigste Fehler nach Fehlerart', (r) => r.key === 'fehler' && r.kind === 'group' && r.q.maxrows === 10);
T('Merkmale mit den meisten Rückweisungen', (r) => r.key === 'erg' && r.kind === 'group' && filt(r, 'MBEWERTG', 'EQ', 'R') && cols(r) === 'T3.KURZTEXT,COUNT()' && !r.unknown.length);
T('Welche Materialien haben die meisten Prüflose?', (r) => r.key === 'los' && r.kind === 'group' && cols(r) === 'T1.MATNR,COUNT()' && r.q.maxrows === 10 && !r.unknown.length);
T('Rückweisequote je Lieferant in diesem Jahr', (r) => r.key === 've' && r.kind === 'quote' && cols(r) === 'T2.LIFNR,T9.NAME1,T1.VBEWERTUNG,COUNTD(PRUEFLOS)' && filt(r, 'VDATUM', 'GE', '20260101'));
T('Rückweisungsquote', (r) => r.kind === 'quote' && cols(r) === 'T1.VBEWERTUNG,COUNTD(PRUEFLOS)');
T('Prüfpläne nach Status', (r) => r.key === 'plan' && cols(r) === 'T1.STATU,COUNT()' && filt(r, 'PLNTY', 'EQ', 'Q'));
T('Prüfpläne für Material 4711', (r) => r.key === 'plan' && r.q.joins.some((j) => j.tab === 'MAPL') && filt(r, 'MATNR', 'EQ', '4711', 'T8') && !r.unknown.length);
T('Meldungen Lieferant 100023 letzte 30 Tage', (r) => r.key === 'meld' && filt(r, 'LIFNUM', 'EQ', '100023') && filt(r, 'ERDAT', 'GE', '20261129') && filt(r, 'ERDAT', 'LE', '20261229'));
T('Prüflose Lieferant Müller im März 2026', (r) => r.key === 'los' && filt(r, 'MCOD1', 'CP', '*MÜLLER*', 'T9') && filt(r, 'ENSTEHDAT', 'GE', '20260301') && filt(r, 'ENSTEHDAT', 'LE', '20260331') && r.q.joins.some((j) => j.tab === 'LFA1' && j.kind === 'I'));
T('Prüflose vom 01.01.2026 bis 31.03.2026 Werk 1010 und 1710', (r) => filt(r, 'WERK', 'IN', '1010,1710') && filt(r, 'ENSTEHDAT', 'GE', '20260101') && filt(r, 'ENSTEHDAT', 'LE', '20260331'));
T('Summe Losmenge nach Material im letzten Monat', (r) => r.key === 'los' && cols(r) === 'T1.MATNR,SUM(LOSMENGE)' && filt(r, 'ENSTEHDAT', 'GE', '20261101') && filt(r, 'ENSTEHDAT', 'LE', '20261130'));
T('die letzten 20 Prüflose', (r) => r.kind === 'list' && r.q.maxrows === 20 && !r.q.filt.length);
T('Meldungen nach Meldungsart und Priorität', (r) => cols(r) === 'T1.QMART,T1.PRIOK,COUNT()');
T('Verwendungsentscheide nach Bewertung Q3 2026', (r) => r.key === 've' && cols(r) === 'T1.VBEWERTUNG,COUNTD(PRUEFLOS)' && filt(r, 'VDATUM', 'GE', '20260701') && filt(r, 'VDATUM', 'LE', '20260930'));
T('Anzahl Merkmalsergebnisse nach Bewertung', (r) => r.key === 'erg' && cols(r) === 'T1.MBEWERTG,COUNT()');
T('Wie ist das Wetter?', (r) => !r.ok);
T('Prüflose mit Farbe blau', (r) => r.ok && r.unknown.includes('farbe') && r.unknown.includes('blau'));
T('Maßnahmen im letzten Quartal nach Lieferant', (r) => r.key === 'mass' && r.ignored.some((x) => /Lieferant/.test(x)));
T('Prüflose Material ABC-100 heute', (r) => filt(r, 'MATNR', 'EQ', 'ABC-100') && filt(r, 'ENSTEHDAT', 'GE', '20261229'));
T('how many inspection lots last month', (r) => r.key === 'los' && r.kind === 'count' && filt(r, 'ENSTEHDAT', 'GE', '20261101'));
T('Rückweisungen pro Monat seit 2025', (r) => r.key === 've' && r.kind === 'time' && filt(r, 'VDATUM', 'GE', '20250101') && filt(r, 'VBEWERTUNG', 'EQ', 'R'));
T('abgeschlossene Meldungen Meldungsart Q2', (r) => filt(r, 'QMDAB', 'FILLED') && filt(r, 'QMART', 'EQ', 'Q2'));
console.log(bad ? `${bad} Fehler` : 'alle Sprachtests bestanden');
