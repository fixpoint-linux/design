# fixpoint-linux design

The shared design system for **fixpoint-linux** sites.

`fixpoint.css` is a single canonical stylesheet (design tokens + shared
components: nav, hero, cards, stack table, timeline, dropdown, code blocks,
footer). Any org page links it directly:

```html
<link rel="stylesheet" href="https://fixpoint-linux.github.io/design/fixpoint.css">
```

Served via GitHub Pages from this repo's root. Component pages may layer their
own small additions after the shared file.

See the [fixpointlinux.org](https://github.com/fixpoint-linux/fixpointlinux.org)
source for a full reference usage.
