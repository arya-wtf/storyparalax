<div align="center">

<img src=".github/assets/banner.jpg" alt="storyparalax" width="100%">

<br><br>

**Turn a story into one unbroken scroll.**
Chapters are places, not sections.

<br>

[![install](https://img.shields.io/badge/npx_skills_add-arya--wtf%2Fstoryparalax-B8351F?style=for-the-badge&labelColor=15100C)](https://github.com/arya-wtf/storyparalax)

<br>

![site types](https://img.shields.io/badge/site_types-3-D9A337?style=flat-square&labelColor=15100C)
![scripts](https://img.shields.io/badge/scripts-11-E0531F?style=flat-square&labelColor=15100C)
![worked examples](https://img.shields.io/badge/worked_examples-3_live-F2EFF8?style=flat-square&labelColor=15100C)
![images](https://img.shields.io/badge/images-Codex_CLI-2853FF?style=flat-square&labelColor=15100C)
![deploy](https://img.shields.io/badge/deploy-Cloudflare_Workers-F0642F?style=flat-square&labelColor=15100C)
![license](https://img.shields.io/badge/license-MIT-EBDCB8?style=flat-square&labelColor=15100C)

</div>

<br>

```bash
npx skills add arya-wtf/storyparalax
```

The skill installs as **`paralaxxnyatu`**. Built for **Claude Code**; any agent that can run shell
commands can follow it.

<br>

---

## 🎯 The problem

Ask a coding agent for a "scroll story" and you get a slide deck with fade-ins:

> section · fade up · section · fade up · section · fade up

Every chapter is its own box. The reader feels each seam. And when you ask it to copy a site's
animations, it copies what a screenshot shows, which is a fraction of what actually moves.

<br>

## 💡 The idea

> ### A chapter is a **place** further down the road,<br>not the next **section** on the page.

The whole story is one world. The screen stays put; a camera travels the world as you scroll.
Chapter 3 is simply further along than chapter 2: the light changes, the travellers keep walking, and
there is never a cut.

<table>
<tr><th align="left">❌ Sections</th><th align="left">✅ One world</th></tr>
<tr><td>Six boxes, six backgrounds</td><td>One landscape; mountains, coast and town are one continuous line</td></tr>
<tr><td>Fade-in when a box arrives</td><td>A dozen depth layers sliding past each other at different speeds</td></tr>
<tr><td>A new colour per section</td><td>One light layer turns dusk into night into sunrise</td></tr>
<tr><td>The hero image belongs to section 1</td><td>The travellers stay on screen from start to finish</td></tr>
<tr><td>"Chapter 2" title cards</td><td>A rising place name and a rail label are the only signs</td></tr>
</table>

<br>

## 🎬 Three worked examples

Every site below was built end to end by an agent following this skill: story, art briefs, rendering,
code, checks and deploy.

<table>
<tr>
<td width="50%" valign="top">

### ↓ Vertical · *Lakon Diponegoro*
<img src=".github/assets/demo-vertical.gif" alt="Lakon Diponegoro, a vertical scroll" width="100%">

The camera **descends** a slope along a zigzag road. Riders flip like wayang puppets at every bend,
and five years of war pass as two nights and a morning.
**[Open it →](https://lakon-diponegoro.helloelux1.workers.dev)**

</td>
<td width="50%" valign="top">

### → Horizontal · *The Iga Crossing*
<img src=".github/assets/demo-horizontal.gif" alt="The Iga Crossing, a horizontal scroll" width="100%">

The camera **tracks sideways** like a painted handscroll. Kyoto burns, the column crosses the Iga
mountains by signal fire, a boat takes over behind a boathouse, the sun rises at Okazaki.
**[Open it →](https://ninja.helloelux1.workers.dev)**

</td>
</tr>
<tr>
<td width="50%" valign="top">

### ◼ Poster · *Astronout*
<img src=".github/assets/demo-poster.gif" alt="Astronout, a poster site" width="100%">

Numbered chapters, motion **measured from a reference site** and matched in density, and a pinned
transformation: the visor closes, the HUD draws itself, the read-outs count up.
**[Open it →](https://astronout.helloelux1.workers.dev)**

</td>
<td width="50%" valign="top">

### Pick a type

| | Use it for |
|---|---|
| **scroll · vertical** | a story or journey, **default** |
| **scroll · horizontal** | the same, when you ask for sideways |
| **poster** | a person, team or product in chapters, often learned from a reference URL |

The agent picks from your words ("nyatu", "cerita", "journey" → scroll; a reference URL or
"micro-interactions" → poster) and says which it chose.

</td>
</tr>
</table>

<br>

## ⚡ The flow

```
   0 ── 📝  Read the prompt     type, story, language, name; one short message of decisions you can overrule
   1 ── 🏗  Scaffold            new_site.sh  → folders, vendored GSAP + Lenis, the finished example to read
   2 ── 🔬  Study               study.cjs    → measure a reference site's motion, not just its screenshots
   3 ── 🗺  Storyboard          every chapter on one number line: place, hour, light, cast, every sentence
   4 ── 🖼  Order the art       render_all.sh → Codex CLI, one image at a time, in the background
   5 ── 🔨  Build               the engine while the art renders; process.sh + fetch_fonts.py for assets
   6 ── ✨  Density pass        something idles, something answers the scroll, everything clickable reacts
   7 ── 🔍  Look, test, fix     shots.cjs + sheet.sh → read the contact sheets; smoke.cjs must say "all clear"
   8 ── 🚀  Ship and report     wrangler deploy, re-test the live URL, link + screenshots + what was not tested
```

A full build takes 30 to 60 minutes, most of it images rendering while the code gets written.
Ask for *"storyboard dulu"* / *"plan first"* and it stops after step 3 with a file you can read.

<br>

## 🧭 How one world works

**One authoring rule.** An item placed at `x = N` (or `y = N` when vertical) sits at the centre of the
screen when the camera is at `N`, at any depth. You storyboard on a single number line; depth only
changes how fast a thing approaches and leaves.

```
   depth   layer                         under the light ↓      above the light ↑
   ─────   ───────────────────────────   ────────────────────   ─────────────────────────
   0.10    far ridges / mist             tinted by the hour     stars, moon
   0.22    giant place names                                    flames, lamps, signal fires
   0.34    mid ridges                                           particle canvas
   0.55    near ridges                                          the story text
   0.78    hills, forests, rooftops
   1.00    road · set pieces · water
     —     travellers (fixed on screen)
   1.08    occluders (the cast swaps behind these)
   ═════   ONE multiply layer: the light
   1.7+    foreground silhouettes (dark ink, work in any light)
```

- **The light.** The world is drawn once, in daylight. One `mix-blend-mode: multiply` layer is keyframed
  along the camera: white for day, amber for dusk, indigo for night. Everything that must glow in the dark
  sits above it.
- **The camera is the timeline.** One paused GSAP timeline whose time *is* the camera position: titles
  erode, names rise, suns set. Scroll back and it plays backwards; jump from the menu and it lands exact.
- **The cast swap.** Travellers never leave the screen. To go from horse to boat, they pass behind a solid
  shape and change while hidden. The exact moment is one formula: `cam = xo − pc / 1.08`.
- **Procedural land.** Seeded noise shaped by per-chapter envelopes draws plains, mountains and coast as
  one line, identical on every screen size.

<br>

## 📦 What's inside

```
skills/paralaxxnyatu/
├── SKILL.md                        the flow, the defaults, and every mistake already made once
├── references/
│   ├── one-scroll-world.md         units · layer stack · light · camera timeline · cast swaps · storyboard
│   ├── vertical-world.md           zigzag road · mist ridges · puppets flip at bends · end-of-journey tilt
│   ├── poster-site.md              skeleton · pinned transformation · idle life · density checklist
│   ├── study.md                    measuring a reference site's motion
│   ├── art.md                      what to order, how to brief Codex, cut-outs, fonts
│   └── ship.md                     screenshots · tests · Cloudflare deploy · the final report
├── scripts/                        11 tools, listed below
├── assets/
│   ├── example-scroll-vertical/    Lakon Diponegoro source, sections tagged [ENGINE] / [WORLD]
│   ├── example-scroll/             The Iga Crossing source
│   ├── example-poster/             Astronout source + the reference-site breakdown
│   └── vendor/                     GSAP 3.12.5 · ScrollTrigger · Lenis 1.1.13
└── evals/                          three test prompts with graders
```

<br>

## 🛠 The scripts

| Script | What it does |
|---|---|
| `new_site.sh` | Lays out a project for `scroll-v`, `scroll` or `poster`, with the matching example to read |
| `study.cjs` | Screenshots a reference every 450 px and records what moves while idle and what animates on arrival |
| `scrub.cjs` | Film strip of one stretch: tells timed, scroll-linked and pinned motion apart |
| `render_all.sh` | Renders every brief with Codex CLI, **one at a time**, skips what exists, flags duplicate images |
| `process.sh` | Cuts a render out (own alpha or `#00FF00` key), trims to the subject, writes WebP |
| `fetch_fonts.py` | Self-hosts Google Fonts; `--glyphs` builds a tiny file for kanji or any big script |
| `shots.cjs` | Screenshots at exact **camera** positions (or screen heights), desktop or phone |
| `sheet.sh` | Tiles screenshots into one contact sheet to review a whole journey at a glance |
| `smoke.cjs` | Desktop, phone and reduced-motion pass: errors, failed requests, overflow, fonts, images |
| `render.sh` | One Codex image from one brief (used by `render_all.sh`) |
| `pw.cjs` | Finds Playwright and an installed Chromium without downloading anything |

<br>

## 🐛 Mistakes it will not make again

Every line here broke a real build first.

| | What went wrong | What the skill does now |
|---|---|---|
| 🎞 | Animations copied from screenshots missed 9 effects, including the biggest | Measure motion with `study.cjs` before designing |
| 🔠 | Giant place names collided with the story text | Words on top, world below; names small and low, or huge and tone-on-tone |
| 🎋 | A bamboo stalk parked on the paragraph the reader stopped at | Tall props go *between* text blocks |
| 🌆 | Text unreadable for twenty units at dusk | Ink flips where the sky crosses mid-grey, checked on screenshots |
| 🥷 | Ninjas invisible at night (on theme, still a bug) | Lift the bottom of the night light; pale outline on cut-outs |
| 🏮 | Lanterns glowing at noon | Never keyframe `opacity` on something driven by a variable |
| 👻 | Headings that never appeared | GSAP reads CSS `translateY(110%)` as px; animate `yPercent` with `fromTo` |
| 🖼 | Two Codex renders came back as the same picture | Render one at a time; check for duplicates |
| 📱 | The phone page was 200 px wider than the phone | Clip what waits off-screen; `smoke.cjs` catches overflow |
| 📈 | A frame-rate number that meant nothing | Headless has no GPU; report a measurement only from a real, visible tab |

<br>

## 💬 Prompting it

```text
/paralaxxnyatu cerita Malin Kundang, 5 babak, bahasa Indonesia, deploy dengan nama malin
```
```text
/paralaxxnyatu the Silk Road told as one scroll, 6 chapters, horizontal like the ninja site
```
```text
/paralaxxnyatu poster type for our design team, learn the motion from https://example.com first
```
```text
/paralaxxnyatu storyboard dulu jangan build: perjalanan Cut Nyak Dhien
```

It never reuses the examples' palettes or typefaces. Each new story gets its own reference object,
inks and type, and says so before building.

<br>

## 🧰 Requirements

| | Needed for |
|---|---|
| Node 18+ and Playwright with a Chromium | screenshots, tests, studying a reference (set `PW_CORE` / `PW_EXE` if it is not found) |
| ImageMagick | cutting out and converting images |
| Python 3 | self-hosting fonts |
| [Codex CLI](https://github.com/openai/codex), signed in | rendering the illustrations (without it, the agent draws the art in SVG) |
| [`wrangler`](https://developers.cloudflare.com/workers/wrangler/) | deploying to Cloudflare Workers (optional) |

<br>

## 🔐 Credentials

The skill **never reads, writes or echoes a key.** Codex uses its own sign-in and `wrangler` its own.
Deploys go to the account you are already logged into, under a name you choose or approve.

<br>

---

<div align="center">
<sub>MIT · built by <a href="https://github.com/arya-wtf">arya-wtf</a> · companion to <a href="https://github.com/arya-wtf/arya-taste">arya-taste</a></sub>
</div>
