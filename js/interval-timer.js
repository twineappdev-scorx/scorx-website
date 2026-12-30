// Running interval timer on train.html. Settings and a running session are kept in localStorage,
// so a reload or a locked phone doesn't lose your place.
(() => {
  'use strict';
  const root = document.getElementById('it');
  if (!root) return;
  const $ = id => document.getElementById('it-' + id);
  const KEY = 'scorx-interval-timer';
  const LEAD = 10; // seconds before the first rep goes

  const DISTANCES = [50, 100, 150, 200, 300, 400, 600, 800, 1000, 1200, 1500, 1600, 2000];
  const fmt = n => Math.floor(n / 60) + ':' + String(Math.floor(n % 60)).padStart(2, '0');
  const range = (min, max, step) => Array.from({ length: (max - min) / step + 1 }, (_, i) => min + i * step);
  const FIELDS = [
    { key: 'dist', label: 'Distance', values: DISTANCES, show: v => v + 'm' },
    { key: 'every', label: 'Rep start every', values: range(15, 900, 5), show: fmt },
    { key: 'reps', label: 'Reps per set', values: range(1, 20, 1), show: String },
    { key: 'sets', label: 'Sets', values: range(1, 10, 1), show: String },
    { key: 'rest', label: 'Set rest', values: range(0, 600, 15), show: fmt }
  ];
  const DEFAULTS = { dist: 400, every: 120, reps: 3, sets: 3, rest: 120 };

  // t0 = epoch ms at which the first rep goes; pausedAt = epoch ms, or 0
  let s = { cfg: { ...DEFAULTS }, on: false, done: false, t0: 0, pausedAt: 0, splits: {} };
  try {
    const o = JSON.parse(localStorage.getItem(KEY));
    if (o && o.cfg) s = Object.assign(s, o);
  } catch (e) { /* storage blocked or unreadable: start fresh */ }
  FIELDS.forEach(f => { if (!f.values.includes(s.cfg[f.key])) s.cfg[f.key] = DEFAULTS[f.key]; });
  const save = () => { try { localStorage.setItem(KEY, JSON.stringify(s)); } catch (e) { /* ignore */ } };

  const plan = c => {
    const a = [{ k: 'lead', a: -LEAD, b: 0 }];
    let t = 0;
    for (let i = 1; i <= c.sets; i++) {
      for (let r = 1; r <= c.reps; r++) { a.push({ k: 'run', set: i, rep: r, id: i + '-' + r, a: t, b: t + c.every }); t += c.every; }
      if (i < c.sets && c.rest) { a.push({ k: 'rest', set: i, a: t, b: t + c.rest }); t += c.rest; }
    }
    return a;
  };
  let P = plan(s.cfg);
  const now = () => ((s.pausedAt || Date.now()) - s.t0) / 1000;
  const cur = t => P.find(p => t < p.b);

  // Sound: every cue is queued on the audio clock, so it stays on time
  let ac = null, q = [];
  const tone = (at, f, d) => {
    const o = ac.createOscillator(), g = ac.createGain();
    o.type = 'square'; o.frequency.value = f; o.connect(g); g.connect(ac.destination);
    g.gain.setValueAtTime(0, at); g.gain.linearRampToValueAtTime(.5, at + .01);
    g.gain.setValueAtTime(.5, at + d - .02); g.gain.linearRampToValueAtTime(0, at + d);
    o.start(at); o.stop(at + d); q.push(o);
  };
  const hush = () => { q.forEach(o => { try { o.stop(); } catch (e) { /* already stopped */ } }); q = []; };
  const audio = async () => {
    try {
      ac = ac || new (window.AudioContext || window.webkitAudioContext)();
      if (ac.state !== 'running') await ac.resume();
      return true;
    } catch (e) { return false; }
  };
  const finishCue = () => { if (ac) for (const k of [0, .3, .6]) tone(ac.currentTime + .05 + k, 880, .2); };
  const queue = async () => {
    hush();
    if (!s.on || s.pausedAt || !await audio()) return;
    hush();
    if (!s.on || s.pausedAt) return;
    const t = now(), n = ac.currentTime;
    const at = (x, f, d) => { if (x > t + .02) tone(n + x - t, f, d); };
    P.forEach((p, i) => {
      if (p.k === 'run') {
        if (i > 1) { at(p.a - 10, 700, .12); at(p.a - 9.8, 700, .12); }
        for (const k of [3, 2, 1]) at(p.a - k, 700, .15);
        at(p.a, 1150, .8);
      }
      if (p.k === 'rest') { at(p.a, 440, .25); at(p.a + .35, 440, .25); }
    });
    const end = P[P.length - 1].b;
    for (const k of [0, .3, .6]) at(end + k, 880, .2);
  };

  let wl = null;
  const awake = async () => {
    if (!s.on || (wl && !wl.released)) return;
    try {
      wl = await navigator.wakeLock.request('screen');
      $('note').textContent = 'Your screen will stay on while the timer runs.';
    } catch (e) {
      $('note').textContent = 'Turn off your phone’s auto-lock: a locked screen can stop the beeps.';
    }
  };
  const sleep = () => { try { if (wl) wl.release(); } catch (e) { /* ignore */ } wl = null; $('note').textContent = ''; };

  const setup = () => {
    $('setup').innerHTML = FIELDS.map(f => {
      const i = f.values.indexOf(s.cfg[f.key]);
      const btn = (dir, d, sign, word, off) => `<button type="button" id="it-${f.key}-${dir}" data-k="${f.key}" data-d="${d}" aria-label="${word} ${f.label.toLowerCase()}"${off ? ' disabled' : ''}>${sign}</button>`;
      return `<div class="it-step"><span>${f.label}</span>${btn('dn', -1, '−', 'Less', i === 0)}<b aria-live="polite">${f.show(s.cfg[f.key])}</b>${btn('up', 1, '+', 'More', i === f.values.length - 1)}</div>`;
    }).join('');
  };

  const table = c => {
    let h = '';
    for (let i = 1; i <= s.cfg.sets; i++) {
      h += `<div class="it-row"><span>Set ${i}</span>`;
      for (let r = 1; r <= s.cfg.reps; r++) {
        const v = Number(s.splits[i + '-' + r]);
        h += `<i class="${c && c.id === i + '-' + r ? 'is-now' : ''}">${v ? fmt(v) : '–'}</i>`;
      }
      h += '</div>';
    }
    if ($('splits').dataset.h !== h) { $('splits').innerHTML = h; $('splits').dataset.h = h; }
  };

  const finish = () => { s.on = false; s.done = true; s.pausedAt = 0; save(); sleep(); };
  const set = (id, v) => { if ($(id).textContent !== v) $(id).textContent = v; };
  const progress = v => { $('prog').style.strokeDasharray = v + ' 200'; };

  const draw = () => {
    const t = now();
    const p = s.on ? cur(t) : null;
    if (s.on && !p) finish();
    const sp = p && p.k === 'run' && s.splits[p.id];
    $('setup').hidden = s.on || s.done;
    $('splits').hidden = !(s.on || s.done);
    $('ctl').hidden = !s.on;
    $('snd').hidden = s.on;
    root.classList.toggle('is-rest', Boolean(p && (p.k === 'rest' || sp)));
    if (!s.on) {
      $('big').disabled = false;
      progress(s.done ? 100 : 0);
      if (s.done) {
        const v = Object.values(s.splits);
        table();
        set('phase', 'Session done');
        set('clock', v.length ? fmt(v.reduce((a, b) => a + b, 0) / v.length) : '✓');
        set('sub', v.length ? 'average split' : '');
        set('pos', v.length ? 'Best ' + fmt(Math.min(...v)) : '');
        set('big', 'New session');
      } else {
        set('phase', 'Ready');
        set('clock', fmt(s.cfg.every));
        set('sub', 'per rep');
        set('pos', `${s.cfg.sets} × ${s.cfg.reps} × ${s.cfg.dist}m`);
        set('big', 'Start');
      }
      return;
    }
    table(p);
    const next = P[P.indexOf(p) + 1];
    progress(100 * (t - p.a) / (p.b - p.a));
    set('clock', fmt(Math.ceil(p.b - t)));
    set('phase', s.pausedAt ? 'Paused' : p.k === 'lead' ? 'Get set' : p.k === 'rest' ? 'Set rest' : sp ? 'Recover' : 'Run ' + s.cfg.dist + 'm');
    set('sub', p.k === 'run' ? (sp ? 'Split ' + fmt(sp) : 'Running ' + fmt(t - p.a)) : 'until go');
    set('pos', p.k === 'run' ? `Set ${p.set}, rep ${p.rep}` : `Next: set ${next.set}, rep 1`);
    set('big', p.k === 'run' ? (sp ? 'Undo split' : 'Finished rep') : p.k === 'rest' ? 'Resting' : 'Starting');
    $('big').disabled = p.k !== 'run' || Boolean(s.pausedAt);
    set('pause', s.pausedAt ? 'Resume' : 'Pause');
  };

  $('setup').addEventListener('click', e => {
    const b = e.target.closest('button');
    if (!b) return;
    const f = FIELDS.find(x => x.key === b.dataset.k);
    const i = f.values.indexOf(s.cfg[f.key]) + Number(b.dataset.d);
    s.cfg[f.key] = f.values[Math.min(f.values.length - 1, Math.max(0, i))];
    P = plan(s.cfg); save(); setup(); draw();
    const same = document.getElementById(b.id);
    if (!same.disabled) same.focus();
  });
  $('big').addEventListener('click', () => {
    const starting = !s.on && !s.done;
    if (s.done) { s.done = false; s.splits = {}; }
    else if (!s.on) {
      s.on = true; s.splits = {}; s.pausedAt = 0; s.t0 = Date.now() + LEAD * 1000;
      P = plan(s.cfg); queue(); awake();
    } else {
      const t = now(), p = cur(t);
      if (!p || p.k !== 'run' || s.pausedAt) return;
      if (s.splits[p.id]) delete s.splits[p.id];
      else {
        s.splits[p.id] = Math.max(1, t - p.a);
        if (p === P[P.length - 1]) { finish(); hush(); finishCue(); }
      }
    }
    save(); draw();
    if (starting) root.scrollIntoView({ block: 'start' });
  });
  $('pause').addEventListener('click', () => {
    if (s.pausedAt) { s.t0 += Date.now() - s.pausedAt; s.pausedAt = 0; queue(); awake(); }
    else { s.pausedAt = Date.now(); hush(); }
    save(); draw();
  });
  $('skip').addEventListener('click', () => {
    const t = now(), p = cur(t);
    if (!p) return;
    // land 3 seconds out so the countdown still sounds; a second tap goes straight on
    const left = p.b - t;
    s.t0 -= (left > 4 ? left - 3 : left) * 1000;
    save(); draw(); queue();
  });
  let arm = 0, armTimer = 0;
  const disarm = () => { arm = 0; clearTimeout(armTimer); set('end', 'End'); };
  $('end').addEventListener('click', () => {
    if (arm) { disarm(); hush(); finish(); draw(); return; }
    arm = 1; set('end', 'Confirm end');
    armTimer = setTimeout(disarm, 3000);
  });
  $('snd').addEventListener('click', async () => {
    if (await audio()) {
      tone(ac.currentTime + .05, 700, .15); tone(ac.currentTime + .4, 1150, .5);
      $('note').textContent = 'No beep? Turn up the volume and switch off silent mode.';
    } else $('note').textContent = 'Sound isn’t available in this browser.';
  });
  document.addEventListener('visibilitychange', () => { if (!document.hidden && s.on) { draw(); queue(); awake(); } });
  // after a reload, sound needs one tap to come back
  document.addEventListener('pointerdown', () => { if (s.on && !s.pausedAt && (!ac || ac.state !== 'running')) { queue(); awake(); } });

  root.hidden = false;
  setup(); draw();
  if (s.on) $('note').textContent = 'Timer resumed. Tap anywhere to turn the beeps back on.';
  setInterval(() => { if (s.on) draw(); }, 100);
})();
