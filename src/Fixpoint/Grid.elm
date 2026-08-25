module Fixpoint.Grid exposing (grid)

{-| A responsive feature grid. Children are typically `Card` nodes. Styled
inline via `Html.Styled` + `css`.
-}

import Css
import Html.Styled as Styled exposing (Html)
import Html.Styled.Attributes exposing (css)


{-| Render a responsive feature grid: `div.grid`.
-}
grid : List (Html msg) -> Html msg
grid children =
    Styled.div
        [ css
            [ Css.property "display" "grid"
            , Css.property "grid-template-columns" "repeat(auto-fit, minmax(220px, 1fr))"
            , Css.property "gap" "16px"
            , Css.marginTop (Css.px 8)
            ]
        ]
        children
