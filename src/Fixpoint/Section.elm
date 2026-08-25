module Fixpoint.Section exposing (view)

{-| A content section with a sticky-anchor id, a heading and a hint.

Renders:

    <section id="…">
      <div class="wrap">
        <h2>title</h2>
        <div class="hint">hint</div>
        …children…
      </div>
    </section>

`children` are appended as siblings after the heading and hint — exactly where
the global sheet styles paragraphs, grids, tables, code blocks, etc. The
section and hint are styled inline via `Html.Styled` + `css`.

-}

import Css
import Fixpoint.Style as Style
import Html.Styled as Styled exposing (Html)
import Html.Styled.Attributes exposing (css, id)


{-| The section styles.
-}
sectionS : List Css.Style
sectionS =
    [ Css.padding2 (Css.px 56) Css.zero
    , Css.borderBottom3 (Css.px 1) Css.solid Style.line
    ]


{-| The hint subtitle styles.
-}
hintS : List Css.Style
hintS =
    [ Css.fontFamilies Style.fontMono
    , Css.fontSize (Css.px 13)
    , Css.color Style.accent2
    , Css.marginBottom (Css.px 22)
    ]


{-| Render a section. `id` is the anchor (e.g. `"idea"`), `title` becomes the
`h2`, `hint` becomes the `div.hint` subtitle, and `children` are the section
body.
-}
view : { id : String, title : String, hint : String, children : List (Html msg) } -> Html msg
view config =
    Styled.section [ id config.id, css sectionS ]
        [ Styled.div [ css [ Style.wrap ] ]
            ([ Styled.h2 [] [ Styled.text config.title ]
             , Styled.div [ css hintS ] [ Styled.text config.hint ]
             ]
                ++ config.children
            )
        ]
