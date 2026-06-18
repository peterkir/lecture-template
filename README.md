# AI-Assisted Development — Setup & Documentation

[![License: MIT](https://img.shields.io/badge/License-MIT-cyan.svg)](LICENSE)

Reveal.js presentation on AI tooling, GitHub Copilot setup, local LLMs, and prompt engineering patterns.

---

## Files

| File | Purpose |
|---|---|
| `index.html` | Presentation — styles, slide markup, and Reveal.js config in one file |
| `content.md` | Raw notes and source links used as reference when editing slides |

---

## Prerequisites

### To view the presentation

| Requirement | Notes |
|---|---|
| Modern browser | Chrome, Edge, or Firefox — Safari works but has minor CSS quirks |
| Internet connection | Reveal.js, themes, and images are loaded from CDN (jsDelivr + Unsplash) |

### To serve with auto-reload (Option A — browser-sync)

| Requirement | Notes |
|---|---|
| [Node.js](https://nodejs.org) ≥ 18 | Includes `npm` and `npx` — check with `node -v` |
| Internet connection on first run | `npx` downloads `browser-sync` automatically; cached after that |

### To serve statically (Option C — npx serve)

| Requirement | Notes |
|---|---|
| [Node.js](https://nodejs.org) ≥ 18 | Same as above |

### To use VS Code Live Server (Option B)

| Requirement | Notes |
|---|---|
| [VS Code](https://code.visualstudio.com) | Any recent version |
| Live Server extension | `ritwickdey.LiveServer` — install from Extensions panel |

---

## Serving the presentation

### Option A — browser-sync (recommended, auto-reload on save)

```bash
npx browser-sync start --server --files "**/*" --no-notify
```

Opens at `http://localhost:3000`. The browser reloads automatically every time you save a file. No global install required — `npx` fetches it on first run.

### Option B — VS Code Live Server extension

1. Install the extension: search `ritwickdey.LiveServer` in the Extensions panel
2. Right-click `index.html` → **Open with Live Server**
3. Browser opens and reloads on every save

### Option C — npx serve (no auto-reload)

```bash
npx serve .
```

Opens at `http://localhost:3000`. Requires a manual hard-refresh (`Ctrl+Shift+R`) after each save.

### Option D — offline / file:// (no server)

Open `index.html` directly in the browser (double-click or drag into browser). No server required and no auto-reload.

---

## Editing slides

All slide markup lives inside `<div class="slides">...</div>` in `index.html`. Each `<section>` is one slide. Nested `<section>` groups enable vertical (down/up) navigation.

```
<section>               ← horizontal slide
  <section>             ← first vertical sub-slide (↓)
  <section>             ← second vertical sub-slide (↓)
</section>
```

Styles and Reveal.js config are in the same file above the slides — scroll past the `<style>` block to reach the content.

---

## Slide layout templates

Each template is a CSS class applied to a wrapper `<div>` inside a `<section>`.

| Class | Layout |
|---|---|
| *(none)* | Bullets only — plain `<ul>` list |
| `.tpl-h2` | 2 horizontal columns — combine `.panel` (image) + `.panel` (bullets) |
| `.tpl-v2` | 2 vertical rows — same panels stacked top/bottom |
| `.tpl-h3` | 3 horizontal columns — use `.card` children |
| `data-background-image` attribute on `<section>` | Full-bleed picture only |

### Example — image left, bullets right

```html
<section>
  <h2>Slide Title</h2>
  <div class="tpl-h2">
    <div class="panel">
      <img src="your-image.jpg" alt="description" />
    </div>
    <div class="panel">
      <ul>
        <li>Bullet one</li>
        <li>Bullet two</li>
      </ul>
    </div>
  </div>
</section>
```

### Example — full-bleed picture

```html
<section
  data-background-image="your-image.jpg"
  data-background-size="cover"
  data-background-position="center">
</section>
```

---

## Navigation

| Key | Action |
|---|---|
| `→` / `←` | Next / previous horizontal slide |
| `↓` / `↑` | Next / previous vertical sub-slide |
| `F` | Fullscreen |
| `S` | Speaker notes view |
| `O` | Slide overview |
| `Esc` | Exit overview / fullscreen |

---

## Design tokens (CSS variables)

Defined in the `<style>` block of `index.html`:

```css
--cyan:   #00d4ff   /* accent colour, headings, bullets */
--violet: #7c3aed   /* tag badges */
--glass:  rgba(8,14,36,0.72)   /* panel background */
--border: rgba(0,212,255,0.18) /* panel border */
```

---

## License

This project is licensed under the **MIT License** — see [LICENSE](LICENSE) for the full text.

**Third-party components:**

| Component | License |
|---|---|
| [reveal.js](https://github.com/hakimel/reveal.js) | MIT |
| [Images via Unsplash](https://unsplash.com/license) | Unsplash License (free use) |
