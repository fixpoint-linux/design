module Fixpoint.Style exposing (stylesheet, wrap, bg, bg2, fg, dim, accent, accent2, line, fontMono, fontSans)

{-| The shared fixpoint-linux design system, shipped as Elm.

`stylesheet` emits a global sheet of element-level resets and cross-cutting /
descendant rules that inline `css` cannot express. Each component styles its
own elements inline with `Html.Styled` + `css`, importing the tokens and
`wrap` from here.

Include `Fixpoint.Style.stylesheet` once near the top of a page's view so the
resets and cross-cutting rules ship with the page (a static pre-render under
happy-dom carries it into the emitted HTML).

-}

import Css
import Css.Global exposing (global, everything, html, body, a, h1, h2, p, ul, selector)
import Html.Styled as Styled exposing (Html)


{-| Background colour token.
-}
bg : Css.Color
bg =
    Css.hex "0b0e11"


{-| Raised background colour token (cards, code blocks, table headers).
-}
bg2 : Css.Color
bg2 =
    Css.hex "10141a"


{-| Foreground text colour token.
-}
fg : Css.Color
fg =
    Css.hex "d8dee6"


{-| Dimmed / secondary text colour token.
-}
dim : Css.Color
dim =
    Css.hex "7d8794"


{-| Accent colour token (green).
-}
accent : Css.Color
accent =
    Css.hex "6ad6a1"


{-| Secondary accent colour token (blue).
-}
accent2 : Css.Color
accent2 =
    Css.hex "8ab4f8"


{-| Hairline border colour token.
-}
line : Css.Color
line =
    Css.hex "1e2730"


{-| Monospace font stack.
-}
fontMono : List String
fontMono =
    [ "SFMono-Regular", "Cascadia Code", "JetBrains Mono", "Fira Code", "Menlo", "Consolas", "monospace" ]


{-| Sans-serif font stack.
-}
fontSans : List String
fontSans =
    [ "-apple-system", "Segoe UI", "Roboto", "Helvetica", "Arial", "sans-serif" ]


{-| The shared content wrapper: max-width, centered, horizontal padding.
-}
wrap : Css.Style
wrap =
    Css.batch
        [ Css.maxWidth (Css.px 780)
        , Css.margin2 Css.zero Css.auto
        , Css.padding2 Css.zero (Css.px 24)
        ]


{-| The element resets + cross-cutting rules every page needs.

Drop this once into a page's view (e.g. first child of the root element) so
the brand styling ships with the page and is carried into static HTML by the
SSG pre-render. Components style their own elements inline.

-}
stylesheet : Html msg
stylesheet =
    global
        [ everything [ Css.boxSizing Css.borderBox, Css.margin Css.zero, Css.padding Css.zero ]
        , html [ Css.property "scroll-behavior" "smooth" ]
        , body
            [ Css.backgroundColor bg
            , Css.color fg
            , Css.fontFamilies fontSans
            , Css.lineHeight (Css.num 1.6)
            , Css.property "-webkit-font-smoothing" "antialiased"
            ]
        , a
            [ Css.color accent2
            , Css.textDecoration Css.none
            , Css.hover [ Css.textDecoration Css.underline ]
            ]
        , h1
            [ Css.property "font-size" "clamp(30px, 5.5vw, 46px)"
            , Css.fontWeight (Css.int 750)
            , Css.letterSpacing (Css.em -0.02)
            , Css.lineHeight (Css.num 1.15)
            , Css.marginBottom (Css.px 16)
            ]
        , h2
            [ Css.fontSize (Css.px 22)
            , Css.fontWeight (Css.int 650)
            , Css.marginBottom (Css.px 6)
            , Css.letterSpacing (Css.em -0.01)
            ]
        , p
            [ Css.color (Css.hex "c3ccd6")
            , Css.marginBottom (Css.px 14)
            ]
        , selector "p code, li code"
            [ Css.fontFamilies fontMono
            , Css.fontSize (Css.em 0.9)
            , Css.backgroundColor bg2
            , Css.border3 (Css.px 1) Css.solid line
            , Css.borderRadius (Css.px 5)
            , Css.padding2 (Css.px 1) (Css.px 6)
            , Css.color accent
            ]
        , ul [ Css.listStyle Css.none ]
        , selector "nav + .wrap" [ Css.paddingTop (Css.px 48) ]
        , selector ".dropdown:hover .menu" [ Css.display Css.block ]
        , selector "ul.checks li"
            [ Css.paddingLeft (Css.px 26)
            , Css.position Css.relative
            , Css.marginBottom (Css.px 10)
            , Css.color (Css.hex "c3ccd6")
            ]
        , selector "ul.checks li::before"
            [ Css.property "content" "\"\\2713\""
            , Css.position Css.absolute
            , Css.left Css.zero
            , Css.color accent
            , Css.fontFamilies fontMono
            ]
        , selector ".headline-card p" [ Css.fontSize (Css.em 0.95) ]
        , selector ".headline-card p:last-child" [ Css.marginBottom Css.zero ]
        , selector ".cta-banner strong" [ Css.color accent ]
        , selector ".tagline b" [ Css.color fg, Css.fontWeight (Css.int 600) ]
        , selector "table.features"
            [ Css.width (Css.pct 100)
            , Css.borderCollapse Css.collapse
            , Css.margin2 (Css.em 1) Css.zero
            , Css.fontSize (Css.em 0.95)
            ]
        , selector "table.features th, table.features td"
            [ Css.border3 (Css.px 1) Css.solid line
            , Css.padding2 (Css.px 10) (Css.px 12)
            , Css.textAlign Css.left
            , Css.verticalAlign Css.top
            ]
        , selector "table.features th"
            [ Css.backgroundColor bg2
            , Css.fontWeight (Css.int 600)
            , Css.fontFamilies fontMono
            , Css.fontSize (Css.px 12)
            , Css.textTransform Css.uppercase
            , Css.letterSpacing (Css.em 0.06)
            , Css.color dim
            ]
        , selector "table.features tr:nth-child(even) td" [ Css.backgroundColor bg2 ]
        , selector "table.features td.name" [ Css.fontFamilies fontMono, Css.whiteSpace Css.noWrap ]
        , selector "table.features td.name a" [ Css.color accent ]
        , selector "table.api"
            [ Css.width (Css.pct 100)
            , Css.borderCollapse Css.collapse
            , Css.margin2 (Css.em 0.8) Css.zero
            , Css.fontSize (Css.em 0.92)
            ]
        , selector "table.api th, table.api td"
            [ Css.border3 (Css.px 1) Css.solid line
            , Css.padding2 (Css.px 6) (Css.px 10)
            , Css.textAlign Css.left
            , Css.verticalAlign Css.top
            ]
        , selector "table.api th" [ Css.backgroundColor bg2, Css.fontWeight (Css.int 600) ]
        , selector "table.api td:first-child" [ Css.whiteSpace Css.noWrap, Css.fontFamilies fontMono ]
        ]
