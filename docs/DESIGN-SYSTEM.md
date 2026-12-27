# Design system

For projects with a user interface. `ui-review` checks every UI batch against it.

## Direction

[one paragraph: mood, references, what makes it distinctive; reference images in docs/design/]

## Colour palette

| Token | Light | Dark |
|---|---|---|
| Background | [hex] | [hex] |
| Surface | [hex] | [hex] |
| Text | [hex] | [hex] |
| Muted text | [hex] | [hex] |
| Accent | [hex] | [hex] |
| Success / warning / danger | [hex / hex / hex] | [hex / hex / hex] |

## Typography

Font: [family and fallback]

| Style | Size | Weight |
|---|---|---|
| Heading | [e.g. 40px] | [bold] |
| Subheading | [e.g. 28px] | [semibold] |
| Body | [e.g. 16px] | [regular] |
| Small | [e.g. 14px] | [regular] |

## Spacing and shape

- Spacing scale: [e.g. 4, 8, 12, 16, 24, 32]
- Radius scale: [e.g. 4, 8, 12, 24]
- Shadow and blur: [values]
- Motion: [durations, easing]

## Components

| Component | Variants | States |
|---|---|---|
| Button | [primary, secondary] | default, hover, focus, disabled, loading |
| Input | [text, select] | default, focus, error, disabled |
| [component] | [variants] | [states] |

## UI toolbox

Pick from the ranked list in [UI-SKILLS.md](UI-SKILLS.md), Tier 1 first.

- **Tier 1 - default:** GSAP, Lenis, anthropics/skills, ui-ux-pro-max, react-bits.
- **Tier 2 - situational:** only when Tier 1 does not cover the need.
- **Tier 3 - niche:** only with a stated reason.

## Screens

- Every screen defines empty, loading, error, filled and long-content states.
- Breakpoints: [e.g. 375px, 768px, 1024px, 1440px]
- Navigation on narrow and wide screens: [pattern for each]

## Accessibility

- Contrast meets WCAG AA; colour is never the only signal.
- Everything works by keyboard, with visible focus.
- Inputs and icon buttons have labels; images have alt text.
- Reduced motion is respected.
- Project-specific: [extra rules, or none]
