module Fixpoint.Checks exposing (view)

{-| A checklist: `ul.checks`. Pass pre-built `li` items — each gets its leading
checkmark from the global `ul.checks li::before` rule. The `li` + checkmark
styling is cross-cutting, so it lives in the global sheet; only `list-style`
is applied inline.
-}

import Css
import Html.Styled as Styled exposing (Html)
import Html.Styled.Attributes exposing (css)


{-| Render a checklist: `ul.checks`.
-}
view : List (Html msg) -> Html msg
view items =
    Styled.ul [ css [ Css.listStyle Css.none ] ] items
