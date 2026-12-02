// ---------- Editorial Studio Kit: Clean Backdrops, UI Props & Motion Helpers ----------
// Antigravity Edition by github.com/naufal-devs
// Inspired by clean Kurzgesagt / editorial storytelling composition (shallow DoF, bokeh, wood floors).

const pulse = (lt, at, len = .35) => (lt > at && lt < at + len) ? 1 - (lt - at) / len : 0;
const pop = (lt, at, len = .3) => clamp((lt - at) / len);

function camOf(lt, t, z0 = 1, z1 = 1.06, len = 4, a = 3, cx = 540, cy = 960) {
  const hh = shake(t * .35, a, 1, 2);
  return { x: cx + hh[0], y: cy + hh[1], z: lerp(z0, z1, clamp(lt / len)), r: 0 };
}

function popIn(ctx, a, x, y, fn) {
  if (a <= 0) return;
  ctx.save(); ctx.translate(x, y);
  const s = backOut(clamp(a));
  ctx.scale(s, s); ctx.globalAlpha *= clamp(a * 2);
  fn(ctx);
  ctx.restore();
}

function ring(ctx, x, y, r, col = '#ffffff', a = 1) {
  if (a <= 0) return;
  ctx.save(); ctx.globalAlpha = a;
  circle(ctx, x, y, r); ctx.lineWidth = 14 * a + 2; ctx.strokeStyle = col; ctx.stroke();
  ctx.restore();
}

function tint(ctx, col, a, op = 'source-over') {
  if (a <= 0) return;
  ctx.save(); ctx.setTransform(1, 0, 0, 1, 0, 0);
  ctx.globalCompositeOperation = op; ctx.globalAlpha = clamp(a);
  ctx.fillStyle = col; ctx.fillRect(0, 0, W, H);
  ctx.restore();
}

// Cozy striped indoor room with window, framed art, and perspective wooden floor at y=1150
// Tip: wrap in `ctx.save(); ctx.filter = 'blur(8px)'; roomBG(...); ctx.restore();` for hero close-ups!
function roomBG(ctx, t, cam, o = {}) {
  applyCam(ctx, cam, .7);
  ctx.fillStyle = o.wall || '#ffd8a8'; ctx.fillRect(-900, -900, 2900, 2100);
  for (let i = -6; i < 16; i++) {
    ctx.fillStyle = 'rgba(255,255,255,.18)';
    ctx.fillRect(i * 140, -900, 60, 2100);
  }
  rrect(ctx, 640, 260, 300, 360, 10); fillStroke(ctx, o.night ? '#1f2b5e' : '#bfe6ff', 7);
  line(ctx, 790, 265, 790, 615, 6); line(ctx, 645, 440, 935, 440, 6);
  if (!o.night) { circle(ctx, 720, 340, 40); ctx.fillStyle = '#fff3b0'; ctx.fill(); }
  rrect(ctx, 150, 330, 300, 220, 8); fillStroke(ctx, '#fff8ea', 7);
  circle(ctx, 300, 440, 60); ctx.fillStyle = '#ffb84a'; ctx.fill();
  applyCam(ctx, cam, 1);
  const fy = o.floorY || 1150;
  ctx.fillStyle = o.floor || '#c98f5a'; ctx.fillRect(-900, fy, 2900, 1700);
  for (let i = 0; i < 12; i++) {
    line(ctx, -900, fy + i * i * 9 + i * 30, 2000, fy + i * i * 9 + i * 30, 3, 'rgba(90,50,20,.25)');
  }
}

// Clean editorial bokeh backdrop (zero noisy wireframe grids!)
function boardBG(ctx, t, cam, col = '#2f6fd6') {
  applyCam(ctx, cam, .6);
  ctx.fillStyle = col; ctx.fillRect(-900, -900, 2900, 3000);
  const R = rng(5);
  for (let i = 0; i < 26; i++) {
    const x = R() * 1300 - 100, y = R() * 2000 - 100;
    circle(ctx, x, y, 10 + R() * 30);
    ctx.fillStyle = 'rgba(255,255,255,.08)'; ctx.fill();
  }
  applyCam(ctx, cam, 1);
}

// Hero close-up smartphone (x,y = center). fn(ctx, sx, sy, sw, sh) draws inside clipped screen!
function bigPhone(ctx, x, y, w, h, fn) {
  ctx.save(); ctx.translate(x, y);
  rrect(ctx, -w / 2 + 10, -h / 2 + 16, w, h, 70); ctx.fillStyle = 'rgba(30,20,40,.25)'; ctx.fill();
  rrect(ctx, -w / 2, -h / 2, w, h, 70); fillStroke(ctx, '#23232c', 8);
  const sx = -w / 2 + 28, sy = -h / 2 + 30, sw = w - 56, sh = h - 60;
  ctx.save(); rrect(ctx, sx, sy, sw, sh, 48); ctx.clip(); fn(ctx, sx, sy, sw, sh); ctx.restore();
  rrect(ctx, -60, -h / 2 + 42, 120, 26, 13); ctx.fillStyle = '#23232c'; ctx.fill();
  ctx.restore();
}

// Clean editorial pill header (calm sentence-case white pill with crisp ink outline)
function pillHeader(ctx, x, y, w, str, a = 1, size = 44) {
  if (a <= 0) return;
  popIn(ctx, a, x, y, c => {
    rrect(c, -w / 2, -48, w, 96, 48); fillStroke(c, 'rgba(255,255,255,.94)', 7);
    text(c, str, 0, 2, size, INK, INK, 0, 'Poppins', 700);
  });
}

// Numbered editorial pill header ("1  Link aneh", "2  Dipaksa cepat")
function signLabel(ctx, x, y, w, n, str, a = 1, col = '#ff4a3a') {
  if (a <= 0) return;
  popIn(ctx, a, x, y, c => {
    rrect(c, -w / 2, -55, w, 110, 55); fillStroke(c, '#fff', 7);
    circle(c, -w / 2 + 55, 0, 42); fillStroke(c, col, 6);
    text(c, String(n), -w / 2 + 55, 3, 52, '#fff', INK, 0);
    text(c, str, 30, 3, 50, INK, INK, 0, 'Poppins', 700);
  });
}

function bigX(ctx, x, y, r, a = 1) {
  if (a <= 0) return;
  popIn(ctx, a, x, y, c => {
    circle(c, 0, 0, r); fillStroke(c, '#ff3b3b', r * .08);
    line(c, -r * .45, -r * .45, r * .45, r * .45, r * .2, '#fff');
    line(c, r * .45, -r * .45, -r * .45, r * .45, r * .2, '#fff');
  });
}

function bigCheck(ctx, x, y, r, a = 1) {
  if (a <= 0) return;
  popIn(ctx, a, x, y, c => {
    circle(c, 0, 0, r); fillStroke(c, '#3fbf7f', r * .08);
    c.beginPath(); c.moveTo(-r * .45, 0); c.lineTo(-r * .1, r * .35); c.lineTo(r * .5, -r * .35);
    c.lineWidth = r * .2; c.strokeStyle = '#fff'; c.lineCap = 'round'; c.lineJoin = 'round'; c.stroke();
  });
}

function heartIcon(ctx, x, y, r, a = 1) {
  if (a <= 0) return;
  ctx.save(); ctx.globalAlpha = a; ctx.translate(x, y);
  ctx.beginPath(); ctx.moveTo(0, r * .35);
  ctx.bezierCurveTo(-r * 1.2, -r * .4, -r * .5, -r * 1.2, 0, -r * .5);
  ctx.bezierCurveTo(r * .5, -r * 1.2, r * 1.2, -r * .4, 0, r * .35);
  ctx.closePath(); fillStroke(ctx, '#ff5a7a', 5);
  ctx.restore();
}
