module Fixpoint.Footer exposing (sep, view)

{-| The page footer.

Renders:

    <footer>
      <div class="wrap">…children…</div>
    </footer>

Children are typically anchor links, `text` nodes and `sep` markers. Styled
inline via `Html.Styled` + `css`.

-}

import Css
import Fixpoint.Style as Style
import Html.Styled as Styled exposing (Html)
import Html.Styled.Attributes exposing (css)


{-| The footer styles.
-}
footerS : List Css.Style
footerS =
    [ Css.paddingTop (Css.px 40)
    , Css.paddingBottom (Css.px 64)
    , Css.textAlign Css.center
    , Css.color Style.dim
    , Css.fontFamilies Style.fontMono
    , Css.fontSize (Css.px 13)
    ]


{-| Render the footer. `children` are placed inside `div.wrap`.
-}
view : List (Html msg) -> Html msg
view children =
    Styled.footer [ css footerS ]
        [ Styled.div [ css [ Style.wrap ] ] children ]


{-| A separator dot (`·`) in the hairline colour.
-}
sep : Html msg
sep =
    Styled.span [ css [ Css.color Style.line ] ] [ Styled.text " · " ]
