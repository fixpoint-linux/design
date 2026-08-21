module Fixpoint.Style exposing (css, stylesheet)

{-| The shared fixpoint-linux design system, shipped as Elm.

`stylesheet` emits a single `<style>` node carrying the _entire_ canonical
stylesheets: design tokens (`:root`) + reset + every component rule (nav, hero
prompt, tagline, sections, hint, cards/grid, stack table, timeline, dropdown,
code blocks, footer, checklists). It is byte-faithful to the design repo's
canonical `fixpoint.css`.

Include `Fixpoint.Style.stylesheet` once near the top of a page's view so the
brand styling ships with the page (a static pre-render under happy-dom carries
it into the emitted HTML). `css` exposes the same stylesheet as a raw string,
for embedding in an existing `<style>` element or an email / non-Elm shell.

-}

import Html exposing (Html, node, text)


{-| The full canonical `fixpoint.css` as a single string.

Reproduced line-for-line from the design repo's `fixpoint.css` (the shared
brand look for fixpoint-linux sites). Each element is one source line; the
lines are joined with newlines, so the string is byte-identical to the CSS
file (including its comments).

-}
css : String
css =
    String.join "\n"
        [ "/* fixpoint.css — the shared fixpoint-linux design system.",
            " *",
            " * Single source of truth for the brand look used by fixpointlinux.org and",
            " * every org component page (dhake, datalog-dafsa, fxstore, …). Link it from",
            " * any page:  <link rel=\"stylesheet\" href=\"https://fixpoint-linux.github.io/design/fixpoint.css\">",
            " * Component pages may layer their own small additions after this file.",
            " *",
            " * Tokens (dark terminal palette) + shared components: nav, hero/prompt, hero",
            " * title, sections, cards/grid, stack table, timeline, dropdown, code blocks,",
            " * footer, checklists. Values are the canonical fixpointlinux.org look.",
            " */",
            ":root {",
            "  --bg: #0b0e11;",
            "  --bg2: #10141a;",
            "  --fg: #d8dee6;",
            "  --dim: #7d8794;",
            "  --accent: #6ad6a1;",
            "  --accent2: #8ab4f8;",
            "  --line: #1e2730;",
            "  --mono: \"SFMono-Regular\", \"Cascadia Code\", \"JetBrains Mono\", \"Fira Code\", Menlo, Consolas, monospace;",
            "  --sans: -apple-system, \"Segoe UI\", Roboto, Helvetica, Arial, sans-serif;",
            "}",
            "* { box-sizing: border-box; margin: 0; padding: 0; }",
            "html { scroll-behavior: smooth; }",
            "body {",
            "  background: var(--bg);",
            "  color: var(--fg);",
            "  font-family: var(--sans);",
            "  line-height: 1.6;",
            "  -webkit-font-smoothing: antialiased;",
            "}",
            ".wrap { max-width: 780px; margin: 0 auto; padding: 0 24px; }",
            "",
            "/* ---------- top nav ---------- */",
            "nav {",
            "  position: sticky;",
            "  top: 0;",
            "  z-index: 50;",
            "  background: rgba(11, 14, 17, 0.88);",
            "  backdrop-filter: blur(8px);",
            "  border-bottom: 1px solid var(--line);",
            "}",
            "nav .wrap {",
            "  display: flex;",
            "  align-items: center;",
            "  justify-content: space-between;",
            "  gap: 16px;",
            "  height: 52px;",
            "  max-width: 780px;",
            "}",
            "nav .brand { font-family: var(--mono); font-size: 14px; color: var(--fg); white-space: nowrap; }",
            "nav .brand .fx { color: var(--accent); }",
            "nav .links { display: flex; align-items: center; gap: 18px; overflow: visible; }",
            "nav .links a { font-family: var(--mono); font-size: 13px; color: var(--dim); white-space: nowrap; }",
            "nav .links a:hover { color: var(--fg); text-decoration: none; }",
            "/* Highlighted nav link (a call-to-action / back-to-org link). */",
            "nav .links a.home { color: var(--accent); font-weight: 600; }",
            "nav .links a.home:hover { color: var(--accent2); }",
            "@media (max-width: 620px) {",
            "  nav .brand { display: none; }",
            "  nav .wrap { justify-content: center; }",
            "}",
            "",
            "/* ---------- hero ---------- */",
            "header { padding: 96px 0 48px; border-bottom: 1px solid var(--line); }",
            ".prompt { font-family: var(--mono); font-size: 15px; color: var(--dim); margin-bottom: 20px; }",
            ".prompt .hash { color: var(--accent2); }",
            ".prompt .dollar { color: var(--dim); }",
            ".prompt .blink { animation: blink 1.1s step-end infinite; }",
            "@keyframes blink { 0%,100% {opacity:1;} 50% {opacity:0;} }",
            "h1 { font-size: clamp(30px, 5.5vw, 46px); font-weight: 750; letter-spacing: -0.02em; line-height: 1.15; margin-bottom: 16px; }",
            "h1 .fx { color: var(--accent); }",
            ".tagline {",
            "  font-family: var(--mono);",
            "  font-size: clamp(14px, 2.6vw, 17px);",
            "  color: var(--dim);",
            "  max-width: 620px;",
            "}",
            ".tagline b { color: var(--fg); font-weight: 600; }",
            "",
            "/* ---------- sections ---------- */",
            "section { padding: 56px 0; border-bottom: 1px solid var(--line); }",
            "h2 { font-size: 22px; font-weight: 650; margin-bottom: 6px; letter-spacing: -0.01em; }",
            ".hint { font-family: var(--mono); font-size: 13px; color: var(--accent2); margin-bottom: 22px; }",
            "p { color: #c3ccd6; margin-bottom: 14px; }",
            "p code, li code { font-family: var(--mono); font-size: 0.9em; background: var(--bg2); border: 1px solid var(--line); border-radius: 5px; padding: 1px 6px; color: var(--accent); }",
            "a { color: var(--accent2); text-decoration: none; }",
            "a:hover { text-decoration: underline; }",
            "",
            "/* ---------- cards / feature grid ---------- */",
            ".grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 16px; margin-top: 8px; }",
            ".card { background: var(--bg2); border: 1px solid var(--line); border-radius: 10px; padding: 18px 18px 16px; }",
            ".card .n { font-family: var(--mono); font-size: 12px; color: var(--accent); display: block; margin-bottom: 8px; }",
            ".card h3 { font-size: 15px; font-weight: 600; margin-bottom: 6px; }",
            ".card p { font-size: 13.5px; color: var(--dim); margin: 0; }",
            "",
            "/* ---------- stack table ---------- */",
            ".stack { width: 100%; border-collapse: collapse; margin-top: 8px; }",
            ".stack th { font-family: var(--mono); font-size: 12px; text-transform: uppercase; letter-spacing: 0.08em; color: var(--dim); text-align: left; padding: 10px 12px; border-bottom: 1px solid var(--line); }",
            ".stack td { padding: 14px 12px; border-bottom: 1px solid var(--line); vertical-align: top; }",
            ".stack tr:last-child td { border-bottom: none; }",
            ".stack td.name { font-family: var(--mono); font-size: 14px; white-space: nowrap; }",
            ".stack td.name a { color: var(--accent); }",
            ".stack td.desc { font-size: 14px; color: #c3ccd6; }",
            ".stack td.desc em { font-style: normal; color: var(--dim); }",
            "",
            "/* ---------- timeline headline ---------- */",
            ".timeline { font-family: var(--mono); font-size: 14px; background: var(--bg2); border: 1px solid var(--line); border-left: 3px solid var(--accent); border-radius: 8px; padding: 18px 20px; margin: 16px 0 20px; overflow-x: auto; white-space: pre; }",
            ".timeline .c { color: var(--accent); }",
            ".timeline .dim { color: var(--dim); }",
            "",
            "/* ---------- dropdown \"components\" submenu ---------- */",
            ".dropdown { position: relative; display: inline-block; }",
            ".dropdown .toggle { font-family: var(--mono); font-size: 13px; color: var(--dim); white-space: nowrap; cursor: pointer; border: none; background: none; padding: 0; }",
            ".dropdown .toggle:hover { color: var(--fg); }",
            ".dropdown .menu {",
            "  display: none; position: absolute; top: 100%; right: 0; z-index: 60;",
            "  min-width: 200px; margin-top: 10px; padding: 6px 0;",
            "  background: var(--bg2); border: 1px solid var(--line); border-radius: 8px;",
            "  box-shadow: 0 8px 24px rgba(0,0,0,0.4);",
            "}",
            ".dropdown .menu a { display: block; font-family: var(--mono); font-size: 13px; color: var(--dim); padding: 7px 16px; white-space: nowrap; }",
            ".dropdown .menu a:hover { color: var(--accent); background: rgba(106,214,161,0.06); text-decoration: none; }",
            ".dropdown .menu a .fx { color: var(--accent); }",
            ".dropdown:hover .menu { display: block; }",
            ".dropdown .menu .ddhake { color: var(--accent); font-weight: 600; }",
            ".dropdown .menu .dfxstore { color: var(--accent); font-weight: 600; }",
            "",
            "/* ---------- code block ---------- */",
            "pre.code { font-family: var(--mono); font-size: 13.5px; background: var(--bg2); border: 1px solid var(--line); border-radius: 10px; padding: 18px 20px; overflow-x: auto; margin: 16px 0; }",
            "pre.code .c { color: var(--dim); }",
            "pre.code .g { color: var(--accent); }",
            "pre.code .k { color: var(--accent2); }",
            "",
            "/* ---------- footer ---------- */",
            "footer { padding: 40px 0 64px; text-align: center; color: var(--dim); font-family: var(--mono); font-size: 13px; }",
            "footer a { color: var(--dim); }",
            "footer .sep { color: var(--line); }",
            "",
            "/* ---------- checklists ---------- */",
            "ul { list-style: none; }",
            "ul.checks li { padding-left: 26px; position: relative; margin-bottom: 10px; color: #c3ccd6; }",
            "ul.checks li::before { content: \"✓\"; position: absolute; left: 0; color: var(--accent); font-family: var(--mono); }",
            ""
        ]


{-| A `<style>` node carrying the full canonical stylesheet.

Drop this once into a page's view (e.g. first child of the root element) so
the brand styling ships with the page and is carried into static HTML by the
SSG pre-render.

-}
stylesheet : Html msg
stylesheet =
    node "style" [] [ text css ]
