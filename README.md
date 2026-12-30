<p align="center">
  <a href="https://sp-night.github.io">
    <img src="https://raw.githubusercontent.com/sp-night/sp-night.github.io/main/public/logo-noite.svg" width="120" alt="SP Night — the Pico do Jaraguá at dusk, aviation beacon lit, the city's lights at the foot of the range">
  </a>
</p>

<h1 align="center">SP Night for <a href="https://omarchy.org/">Omarchy</a></h1>

<p align="center">
  <strong>The sodium lamp turns the whole city this colour.</strong><br>
  A dark colour scheme with São Paulo as its reference — the sodium street lamp,<br>
  exposed concrete, the free span of the MASP, the drizzle before the rain.
</p>

<p align="center">
  <a href="https://sp-night.github.io"><strong>sp-night.github.io</strong></a>
  &nbsp;·&nbsp;
  <a href="https://sp-night.github.io/palette">palette</a>
  &nbsp;·&nbsp;
  <a href="https://sp-night.github.io/spec">spec</a>
  &nbsp;·&nbsp;
  <a href="https://sp-night.github.io/ports">ports</a>
</p>

---

## The flavours

All three are dark, by decision. The previews below are synthetic — drawn from the
palette itself, so they can never drift from what you install.

### Noite Paulista — `sp_night_noite.toml`

The city at 3am. Blue-violet dark, the sodium lamp burning warm on top.

![Omarchy themed with SP Night Noite Paulista](assets/preview-noite.svg)

### Garoa — `sp_night_garoa.toml`

The same window, seen through the drizzle. Flat grey — the garoa does not cool
the city down, it washes it out.

![Omarchy themed with SP Night Garoa](assets/preview-garoa.svg)

### Pico do Jaraguá — `sp_night_jaragua.toml`

The same night, seen from the city's highest point. Near-black surfaces, with
the forest left to the accents — and the red-and-white tower lit at the summit.

![Omarchy themed with SP Night Pico do Jaraguá](assets/preview-jaragua.svg)

## Install

Clone the repository and pick a flavour:

```sh
git clone https://github.com/sp-night/omarchy.git
cd omarchy
./install.sh garoa
omarchy theme set sp-night-garoa
```

That builds a theme folder in `~/.config/omarchy/themes/`. Omarchy colours the
whole desktop from its `colors.toml`, and the apps that have an SP Night port of
their own (foot, Ghostty, Alacritty, Kitty, Helix, btop) get that port's file instead
of a generated one. It also links `~/.config/eza/theme.yml` to the current
theme, unless you already have one.

Only want the palette? It is a single file:

```sh
mkdir -p ~/.config/omarchy/themes/sp-night-garoa
curl -Lo ~/.config/omarchy/themes/sp-night-garoa/colors.toml \
  https://raw.githubusercontent.com/sp-night/omarchy/main/themes/sp_night_garoa.toml
```

> [!NOTE]
> `omarchy theme install` expects a repository that holds a single theme, and
> drops terminal configs from it. Use the script instead.

A foot window that is already open keeps Omarchy's own cursor colour, so open a
new one after switching.

Garoa ships a wallpaper; for the other two, add your own to `backgrounds/`.
The wallpaper is a photograph under its own licence, not MIT: see
[the credits](https://github.com/sp-night/omarchy/blob/main/backgrounds/CREDITS.md).

`brown` is deliberately absent: the palette has no measured brown, and
Omarchy derives one from `orange` on its own.

## What gets themed

| `colors.toml` key | Role | Meaning |
|---|---|---|
| `accent` | `ui.accent` | the focused window's border and the shell's highlights, in *sódio* |
| `hyprland_inactive_border` | `ui.border` | every other window is held by *fiação*, the overhead wiring |
| `background` / `foreground` | `ui.bg` / `ui.fg` | *laje* under the main text |
| `dark_background` / `darker_background` | `ui.bg_deep` | both sink to the *vão*, the deepest surface the palette measures |
| `lighter_background` | `ui.panel` | raised surfaces are exposed concrete |
| `selection` / `selection_foreground` | `ui.selection` / `ui.fg` | *vidro*, glass reflecting the street |
| `bright_foreground` / `light_foreground` | `ui.fg_bright` / `ui.fg` | one measured step above the main text, not two |
| `dark_foreground` / `muted` | `ui.fg_dim` / `ui.fg_muted` | secondary text, then placeholders, line numbers and hints |
| `red` … `magenta` / `bright_*` | `ansi.*` | the same ANSI mapping as every terminal port |
| `orange` | `syntax.constant` | numbers and constants in the generated editor themes, in *sódio* |

No hex in this repo was picked by hand. Every value comes from the
[SP Night palette](https://sp-night.github.io/palette) through its role layer,
both published as data:
[`palette.json`](https://sp-night.github.io/palette.json) and
[`roles.json`](https://sp-night.github.io/roles.json). The contrast floors those
colours have to clear are [written down in the spec](https://sp-night.github.io/spec)
and enforced in CI.

## The mapping

[`omarchy.toml.tmpl`](omarchy.toml.tmpl) is the full record of which `colors.toml` key means which
role — the table above in complete form. The files in
[`themes/`](themes) are what it resolves to, one per flavour.

You never need it to use the theme: the shipped files are plain text and final.
It is here so the mapping survives, and so a retuned palette can be rolled
through this port without anyone re-deciding which colour the focused window wears.

## License

[MIT](LICENSE)
