module Fixpoint.Hero exposing (Config, blink, dollar, fx, hash, view)

{-| The hero / masthead.

Renders:

    <header>
      <div class="wrap">
        <div class="prompt">…</div>
        <h1>…</h1>
        <div class="tagline">…</div>
      </div>
    </header>

Build the `prompt` and `title` lists with the small helpers here (`hash`,
`dollar`, `blink` for the prompt line; `fx` for an accented span in the title
or tagline). All styling is applied inline via `Html.Styled` + `css`; the
`b` inside the tagline and the `h1` itself are styled by the global sheet.

-}

import Css
import Css.Animations
import Fixpoint.Style as Style
import Html.Styled as Styled exposing (Html)
import Html.Styled.Attributes exposing (css)


{-| The hero content: the prompt line, the `h1` title, and the tagline. Each
field is a list of child nodes rendered inside its styled container.
-}
type alias Config msg =
    { prompt : List (Html msg)
    , title : List (Html msg)
    , tagline : List (Html msg)
    }


{-| The hero header styles.
-}
headerS : List Css.Style
headerS =
    [ Css.paddingTop (Css.px 96)
    , Css.paddingBottom (Css.px 48)
    , Css.borderBottom3 (Css.px 1) Css.solid Style.line
    ]


{-| The prompt line styles.
-}
promptS : List Css.Style
promptS =
    [ Css.fontFamilies Style.fontMono
    , Css.fontSize (Css.px 15)
    , Css.color Style.dim
    , Css.marginBottom (Css.px 20)
    ]


{-| The tagline styles. The `b` inside is styled by the global `.tagline b`
rule.
-}
taglineS : List Css.Style
taglineS =
    [ Css.fontFamilies Style.fontMono
    , Css.property "font-size" "clamp(14px, 2.6vw, 17px)"
    , Css.color Style.dim
    , Css.maxWidth (Css.px 620)
    ]


{-| Render the hero header.
-}
view : Config msg -> Html msg
view config =
    Styled.header [ css headerS ]
        [ Styled.div [ css [ Style.wrap ] ]
            [ Styled.div [ css promptS ] config.prompt
            , Styled.h1 [] config.title
            , Styled.div [ css taglineS ] config.tagline
            ]
        ]


{-| The prompt hash glyph (`#`) in the secondary accent colour.
-}
hash : Html msg
hash =
    Styled.span [ css [ Css.color Style.accent2 ] ] [ Styled.text "#" ]


{-| The prompt dollar glyph (`$`) in the dim colour.
-}
dollar : Html msg
dollar =
    Styled.span [ css [ Css.color Style.dim ] ] [ Styled.text "$" ]


{-| The blinking cursor (`▊`). Blinks via an inline keyframes animation.
-}
blink : Html msg
blink =
    Styled.span
        [ css
            [ Css.animationName
                (Css.Animations.keyframes
                    [ ( 0, [ Css.Animations.opacity (Css.num 1) ] )
                    , ( 50, [ Css.Animations.opacity (Css.num 0) ] )
                    , ( 100, [ Css.Animations.opacity (Css.num 1) ] )
                    ]
                )
            , Css.animationDuration (Css.sec 1.1)
            , Css.property "animation-timing-function" "step-end"
            , Css.animationIterationCount Css.infinite
            ]
        ]
        [ Styled.text "▊" ]


{-| An accented span used to colour part of the title or prompt in the accent
colour.
-}
fx : List (Html msg) -> Html msg
fx children =
    Styled.span [ css [ Css.color Style.accent ] ] children
