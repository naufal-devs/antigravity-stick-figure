# Editorial-Cartoon Color Palettes (`/stick-figure`)
> **Antigravity Editorial Edition** by [naufal-devs](https://github.com/naufal-devs)

Choose **one cohesive, calm palette per scene** (no harsh neon-on-black or noisy wireframe grids!). Follow the **60–30–10 rule**:
- **60% Calm Background:** Warm striped cream wall, clean cobalt/navy bokeh, or soft sunlit sky.
- **30% Grounded Stage & Props:** Warm wood planks, crisp white cards/phones (`#ffffff`), cel-shaded solid clothing.
- **10% Punchy Focal Accent:** Alert coral red (`#ff3b3b`), fresh emerald (`#3fbf7f`), or honey amber (`#ffc83a`).

## Ink & Shading Standards
- **Primary Ink Outline:** `#221c22` (warm deep charcoal — softer and cleaner than pure `#000000`).
- **Stickman Head:** `#f6f2ea` with cel-shade `#dcd5ca`.
- **Contact Shadows:** `rgba(40, 20, 30, 0.22)` soft ellipse under feet and props.
- **Typography Style:** Calm white pill headers (`#ffffff` + `#221c22` text, sentence-case) instead of shouting neon boxes.

---

## 6 Studio-Proven Presets

### 1. Cozy Striped Home / Indoor (`roomBG` Default)
- **Wall:** `#ffd8a8` with vertical `rgba(255,255,255,0.18)` stripes
- **Wood Floor:** `#c98f5a` with perspective plank lines `rgba(90,50,20,0.25)`
- **Character Solids:** Orange `#ff8a3a`, Sage `#3f8f6a`, Rose `#c25a8a`
- **Best for:** Relatable everyday hooks, family scenes, library/office analogies, warm finales.

### 2. Clean Editorial Cobalt (`boardBG` Default)
- **Backdrop:** `#2f6fd6` (or ocean `#2374b5`) with 26 soft translucent bokeh circles (`rgba(255,255,255,0.08)`)
- **Cards / Pills:** Crisp `#ffffff` with `#221c22` outline
- **Accents:** Alert Red `#ff3b3b`, Honey Yellow `#ffd23a`, Success Green `#3fbf7f`
- **Best for:** Numbered lists (`1`, `2`, `3`), giant stopwatch/icon shots, step-by-step myth-busting.

### 3. Deep Midnight Tech & Spotlight (Calm, NOT Neon)
- **Backdrop:** `#12234d` → `#1b356e` with subtle tiny floating dust motes (`rgba(255,255,255,0.12)`)
- **Card / Badge:** Crisp `#ffffff` card with terracotta/coral header (`#d94e2a`) or golden padlocks (`#ffc83a`)
- **Best for:** Behind-the-scenes digital data (`QR = identitas toko`, encryption packets, night security guard with warm flashlight beam `#ffe9a0`).

### 4. Warung & Local Street (Warm Indonesian Everyday)
- **Wall:** `#f4e7c8` with red-white awning stripes (`#d94235` / `#f5f5f5`)
- **Wooden Counter:** `#b8733a` top, `#8c5024` front
- **Accents:** Bright QRIS red `#d94235`, colorful shelf jars (`#ff7038`, `#ffd23a`, `#3fbf7f`, `#3a7bff`)
- **Best for:** Warung/cafe hooks, QRIS, retail, daily life stories.

### 5. Sunny Storybook Outdoors
- **Sky:** `#46aef2` → `#d8f3ff` (`drawSky` + `drawSun` + `drawCloud`)
- **Hills / Meadow:** `#62c26e` / `#4da65a`
- **Best for:** Science, nature, animals, triumphant open-sky payoffs.

### 6. Soft Alert / Tension Shift
- **Technique:** Start with `roomBG` or `boardBG`, then blend a subtle screen tint (`tint(ctx, '#ff2a2a', 0.25)`) or switch `roomBG(..., { night: 1, wall: '#e0b98c' })` when tension spikes!
