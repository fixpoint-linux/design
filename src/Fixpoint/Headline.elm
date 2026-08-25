module Fixpoint.Headline exposing (card, view)

{-| Headline feature cards: a responsive grid of `.headline-card` elements.

Renders:

    <div class="headline">…</div>

and for `card`:

    <div class="headline-card">
      <span class="n">n</span>
      <h3>…title…</h3>
      …body…
    </div>

All styling is applied inline via `Html.Styled` + `css`; the `p` elements in
`body` are styled by the global `.headline-card p` rules.

-}

import Css
import Css.Media
import Fixpoint.Style as Style
import Html.Styled as Styled exposing (Html)
import Html.Styled.Attributes exposing (css)


{-| The headline grid container styles.
-}
gridS : List Css.Style
gridS =
    [ Css.property "display" "grid"
    , Css.property "grid-template-columns" "1fr 1fr"
    , Css.property "gap" "16px"
    , Css.margin2 (Css.em 1) Css.zero
    , Css.Media.withMedia [ Css.Media.all [ Css.Media.maxWidth (Css.px 620) ] ] [ Css.property "grid-template-columns" "1fr" ]
    ]


{-| The card container styles.
-}
cardS : List Css.Style
cardS =
    [ Css.backgroundColor Style.bg2
    , Css.border3 (Css.px 1) Css.solid Style.line
    , Css.borderLeft3 (Css.px 4) Css.solid Style.accent2
    , Css.borderRadius (Css.px 8)
    , Css.padding2 (Css.px 16) (Css.px 18)
    ]


{-| The card heading styles.
-}
h3S : List Css.Style
h3S =
    [ Css.marginTop Css.zero
    , Css.fontSize (Css.em 1.02)
    ]


{-| The `n` marker span styles.
-}
nS : List Css.Style
nS =
    [ Css.fontFamilies Style.fontMono
    , Css.fontSize (Css.px 12)
    , Css.color Style.accent
    , Css.display Css.block
    , Css.marginBottom (Css.px 6)
    ]


{-| A responsive headline grid container.
-}
view : List (Html msg) -> Html msg
view children =
    Styled.div [ css gridS ] children


{-| A single headline card.

`n` is the small number/letter marker (e.g. `"01"` or `"α"`).
`title` and `body` are lists of `Html msg` (unlike `Fixpoint.Card` which takes
a `String` title).

-}
card : { n : String, title : List (Html msg), body : List (Html msg) } -> Html msg
card config =
    Styled.div [ css cardS ]
        ([ Styled.span [ css nS ] [ Styled.text config.n ]
         , Styled.h3 [ css h3S ] config.title
         ]
            ++ config.body
        )
