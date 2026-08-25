module Fixpoint.Cta exposing (view)

{-| Call-to-action banner with a button-style link.

Renders:

    <div class="cta-banner">
      <div>…body…</div>
      <a class="cta-btn" href="…">label</a>
    </div>

All styling is applied inline via `Html.Styled` + `css`; a `strong` inside
`body` is styled by the global `.cta-banner strong` rule.

-}

import Css
import Fixpoint.Style as Style
import Html.Styled as Styled exposing (Attribute, Html)
import Html.Styled.Attributes exposing (css, href)


{-| The banner container styles.
-}
bannerS : List Css.Style
bannerS =
    [ Css.displayFlex
    , Css.alignItems Css.center
    , Css.justifyContent Css.spaceBetween
    , Css.property "gap" "16px"
    , Css.flexWrap Css.wrap
    , Css.backgroundColor Style.bg2
    , Css.color Style.fg
    , Css.border3 (Css.px 1) Css.solid Style.line
    , Css.borderLeft3 (Css.px 4) Css.solid Style.accent
    , Css.borderRadius (Css.px 8)
    , Css.padding2 (Css.px 18) (Css.px 20)
    , Css.margin2 (Css.em 1.2) Css.zero
    , Css.fontSize (Css.em 1.02)
    ]


{-| The button-style link styles.
-}
btnS : List Css.Style
btnS =
    [ Css.display Css.inlineBlock
    , Css.backgroundColor Style.accent
    , Css.color Style.bg
    , Css.fontWeight (Css.int 600)
    , Css.padding2 (Css.px 10) (Css.px 20)
    , Css.borderRadius (Css.px 6)
    , Css.textDecoration Css.none
    , Css.whiteSpace Css.noWrap
    , Css.hover
        [ Css.backgroundColor Style.accent2
        , Css.color Style.bg
        , Css.textDecoration Css.none
        ]
    ]


{-| A CTA banner with a button-style link.

`body` is a list of `Html msg` for the left-hand content.
`href` is the link target.
`label` is the button text.
`attrs` are extra attributes applied to the `a` — e.g.
`attribute "data-mfe-route" "/…"` for in-shell MFE navigation.

-}
view : { body : List (Html msg), href : String, label : String, attrs : List (Attribute msg) } -> Html msg
view config =
    Styled.div [ css bannerS ]
        [ Styled.div [] config.body
        , Styled.a ([ css btnS, href config.href ] ++ config.attrs) [ Styled.text config.label ]
        ]
