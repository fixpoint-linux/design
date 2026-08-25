module Fixpoint.Card exposing (view)

{-| A single feature / principle card.

Renders:

    <div class="card">
      <span class="n">n</span>
      <h3>title</h3>
      <p>…body…</p>
    </div>

All styling is applied inline via `Html.Styled` + `css`.

-}

import Css
import Fixpoint.Style as Style
import Html.Styled as Styled exposing (Html)
import Html.Styled.Attributes exposing (css)


{-| The card container styles.
-}
cardS : List Css.Style
cardS =
    [ Css.backgroundColor Style.bg2
    , Css.border3 (Css.px 1) Css.solid Style.line
    , Css.borderRadius (Css.px 10)
    , Css.padding2 (Css.px 18) (Css.px 18)
    , Css.paddingBottom (Css.px 16)
    ]


{-| The `n` marker span styles.
-}
nS : List Css.Style
nS =
    [ Css.fontFamilies Style.fontMono
    , Css.fontSize (Css.px 12)
    , Css.color Style.accent
    , Css.display Css.block
    , Css.marginBottom (Css.px 8)
    ]


{-| The card heading styles.
-}
h3S : List Css.Style
h3S =
    [ Css.fontSize (Css.px 15)
    , Css.fontWeight (Css.int 600)
    , Css.marginBottom (Css.px 6)
    ]


{-| The card body paragraph styles.
-}
pS : List Css.Style
pS =
    [ Css.fontSize (Css.px 13.5)
    , Css.color Style.dim
    , Css.margin Css.zero
    ]


{-| Render a card. `n` is the small number/letter marker (e.g. `"01"` or
`"α"`), `title` is the heading, and `body` is the paragraph content.
-}
view : { n : String, title : String, body : List (Html msg) } -> Html msg
view config =
    Styled.div [ css cardS ]
        [ Styled.span [ css nS ] [ Styled.text config.n ]
        , Styled.h3 [ css h3S ] [ Styled.text config.title ]
        , Styled.p [ css pS ] config.body
        ]
