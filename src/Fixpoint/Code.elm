module Fixpoint.Code exposing (block, c, g, inline, k)

{-| Terminal-style code blocks with the canonical colour spans: `.c` (dim /
comment), `.g` (accent) and `.k` (accent2). Styled inline via `Html.Styled` +
`css`.

Build a `block` from a list of `text` nodes and the colour helpers, e.g.:

    Code.block
        [ Code.c "# build the Dhall interpreter"
        , text "\\n"
        , Code.k "$"
        , text " "
        , Code.g "cd"
        , text " dhall-c"
        ]

-}

import Css
import Fixpoint.Style as Style
import Html.Styled as Styled exposing (Html)
import Html.Styled.Attributes exposing (css)


{-| A code block: `pre.code`.
-}
block : List (Html msg) -> Html msg
block children =
    Styled.pre
        [ css
            [ Css.fontFamilies Style.fontMono
            , Css.fontSize (Css.px 13.5)
            , Css.backgroundColor Style.bg2
            , Css.border3 (Css.px 1) Css.solid Style.line
            , Css.borderRadius (Css.px 10)
            , Css.padding2 (Css.px 18) (Css.px 20)
            , Css.overflowX Css.auto
            , Css.margin2 (Css.px 16) Css.zero
            ]
        ]
        children


{-| A dim / comment span: `span.c`.
-}
c : String -> Html msg
c s =
    Styled.span [ css [ Css.color Style.dim ] ] [ Styled.text s ]


{-| An accent span: `span.g` (typically command names).
-}
g : String -> Html msg
g s =
    Styled.span [ css [ Css.color Style.accent ] ] [ Styled.text s ]


{-| An accent-2 span: `span.k` (typically `$` prompts / keywords).
-}
k : String -> Html msg
k s =
    Styled.span [ css [ Css.color Style.accent2 ] ] [ Styled.text s ]


{-| Inline code: `code[text s]`. Styled by the global `p code, li code` rule.
-}
inline : String -> Html msg
inline s =
    Styled.code [] [ Styled.text s ]
