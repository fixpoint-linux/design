module Fixpoint.Callout exposing (note, warn)

{-| Callout boxes: a green note and a red warning for asides and warnings.
Styled inline via `Html.Styled` + `css`.

Renders:

    <p>…green note…</p>
    <p>…red warning…</p>

-}

import Css
import Fixpoint.Style as Style
import Html.Styled as Styled exposing (Html)
import Html.Styled.Attributes exposing (css)


{-| The note callout styles (green).
-}
noteS : List Css.Style
noteS =
    [ Css.backgroundColor (Css.hex "1a2e24")
    , Css.borderLeft3 (Css.px 4) Css.solid Style.accent
    , Css.padding2 (Css.px 10) (Css.px 14)
    , Css.borderRadius (Css.px 6)
    , Css.margin2 (Css.em 1) Css.zero
    , Css.color (Css.hex "d8dee6")
    ]


{-| The warning callout styles (red).
-}
warnS : List Css.Style
warnS =
    [ Css.backgroundColor (Css.hex "2e1a1e")
    , Css.borderLeft3 (Css.px 4) Css.solid (Css.hex "ff7b72")
    , Css.padding2 (Css.px 10) (Css.px 14)
    , Css.borderRadius (Css.px 6)
    , Css.margin2 (Css.em 1) Css.zero
    , Css.color (Css.hex "ffd7d5")
    ]


{-| A green note callout.
-}
note : List (Html msg) -> Html msg
note children =
    Styled.p [ css noteS ] children


{-| A red warning callout.
-}
warn : List (Html msg) -> Html msg
warn children =
    Styled.p [ css warnS ] children
