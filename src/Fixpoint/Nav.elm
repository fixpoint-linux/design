module Fixpoint.Nav exposing (Config, dropdown, homeLink, link, menuItem, menuItemAccent, menuItemFx, view)

{-| The sticky top navigation bar.

Renders the site's nav structure exactly as the canonical stylesheet expects:

    <nav>
      <div class="wrap">
        <span class="brand">…</span>
        <span class="links">…</span>
      </div>
    </nav>

`links` are the ordinary anchor links rendered inside `span.links`; `extra`
holds any additional items appended at the end of the links row — typically
the `components` `dropdown`. `brand` is the monospace brand (e.g. an `fx`
span plus `://…` text). All styling is applied inline via `Html.Styled` +
`css`, importing the `wrap` helper from `Fixpoint.Style`.

-}

import Css
import Css.Media
import Fixpoint.Style as Style
import Html.Styled as Styled exposing (Html)
import Html.Styled.Attributes exposing (attribute, css, href)


{-| Everything `view` needs: the brand, the plain anchor links, and any extra
items (such as a `dropdown`) rendered after the links inside the links row.
-}
type alias Config msg =
    { brand : Html msg
    , links : List (Html msg)
    , extra : List (Html msg)
    }


{-| The sticky nav bar styles.
-}
navS : List Css.Style
navS =
    [ Css.position Css.sticky
    , Css.top Css.zero
    , Css.zIndex (Css.int 50)
    , Css.backgroundColor (Css.rgba 11 14 17 0.88)
    , Css.property "backdrop-filter" "blur(8px)"
    , Css.borderBottom3 (Css.px 1) Css.solid Style.line
    ]


{-| The nav wrapper (inside `Style.wrap`).
-}
navWrapS : List Css.Style
navWrapS =
    [ Css.displayFlex
    , Css.alignItems Css.center
    , Css.justifyContent Css.spaceBetween
    , Css.property "gap" "16px"
    , Css.flexWrap Css.wrap
    , Css.property "row-gap" "6px"
    , Css.padding2 (Css.px 10) (Css.px 24)
    , Css.minHeight (Css.px 52)
    , Css.maxWidth (Css.px 780)
    , Css.Media.withMedia [ Css.Media.all [ Css.Media.maxWidth (Css.px 620) ] ] [ Css.justifyContent Css.center ]
    ]


{-| The brand span styles.
-}
brandS : List Css.Style
brandS =
    [ Css.fontFamilies Style.fontMono
    , Css.fontSize (Css.px 14)
    , Css.color Style.fg
    , Css.whiteSpace Css.noWrap
    , Css.Media.withMedia [ Css.Media.all [ Css.Media.maxWidth (Css.px 620) ] ] [ Css.display Css.none ]
    ]


{-| The links row span styles.
-}
linksS : List Css.Style
linksS =
    [ Css.displayFlex
    , Css.alignItems Css.center
    , Css.property "column-gap" "18px"
    , Css.property "row-gap" "6px"
    , Css.flexWrap Css.wrap
    , Css.overflow Css.visible
    ]


{-| A plain nav link style.
-}
navLinkS : List Css.Style
navLinkS =
    [ Css.fontFamilies Style.fontMono
    , Css.fontSize (Css.px 13)
    , Css.color Style.dim
    , Css.whiteSpace Css.noWrap
    , Css.hover [ Css.color Style.fg, Css.textDecoration Css.none ]
    ]


{-| The highlighted home-link extra styles.
-}
homeLinkS : List Css.Style
homeLinkS =
    [ Css.color Style.accent
    , Css.fontWeight (Css.int 600)
    , Css.hover [ Css.color Style.accent2 ]
    ]


{-| A dropdown menu link style.
-}
menuLinkS : List Css.Style
menuLinkS =
    [ Css.display Css.block
    , Css.fontFamilies Style.fontMono
    , Css.fontSize (Css.px 13)
    , Css.color Style.dim
    , Css.padding2 (Css.px 7) (Css.px 16)
    , Css.whiteSpace Css.noWrap
    , Css.hover
        [ Css.color Style.accent
        , Css.backgroundColor (Css.rgba 106 214 161 0.06)
        , Css.textDecoration Css.none
        ]
    ]


{-| The dropdown wrapper span styles.
-}
dropdownS : List Css.Style
dropdownS =
    [ Css.position Css.relative, Css.display Css.inlineBlock ]


{-| The dropdown toggle button styles.
-}
toggleS : List Css.Style
toggleS =
    [ Css.fontFamilies Style.fontMono
    , Css.fontSize (Css.px 13)
    , Css.color Style.dim
    , Css.whiteSpace Css.noWrap
    , Css.cursor Css.pointer
    , Css.borderStyle Css.none
    , Css.backgroundColor Css.transparent
    , Css.padding Css.zero
    , Css.hover [ Css.color Style.fg ]
    ]


{-| The dropdown menu span styles. Hover-visible via the global rule.
-}
menuS : List Css.Style
menuS =
    [ Css.display Css.none
    , Css.position Css.absolute
    , Css.top (Css.pct 100)
    , Css.right Css.zero
    , Css.zIndex (Css.int 60)
    , Css.minWidth (Css.px 200)
    , Css.marginTop (Css.px 10)
    , Css.padding2 (Css.px 6) Css.zero
    , Css.backgroundColor Style.bg2
    , Css.border3 (Css.px 1) Css.solid Style.line
    , Css.borderRadius (Css.px 8)
    , Css.boxShadow4 (Css.px 0) (Css.px 8) (Css.px 24) (Css.rgba 0 0 0 0.4)
    , Css.before
        [ Css.property "content" "\"\""
        , Css.position Css.absolute
        , Css.top (Css.px -10)
        , Css.left Css.zero
        , Css.right Css.zero
        , Css.height (Css.px 10)
        ]
    ]


{-| Render the full sticky nav. `extra` items appear after `links`, still
inside `span.links`.
-}
view : Config msg -> Html msg
view config =
    Styled.nav [ css navS ]
        [ Styled.div [ css ([ Style.wrap ] ++ navWrapS) ]
            [ Styled.span [ css brandS ] [ config.brand ]
            , Styled.span [ css linksS ] (config.links ++ config.extra)
            ]
        ]


{-| A plain nav link: `a[href=url][label]`. Used for the ordinary anchor links
in the links row.
-}
link : String -> String -> Html msg
link url label =
    Styled.a [ css navLinkS, href url ] [ Styled.text label ]


{-| A highlighted nav link (`a.home`) for a call-to-action or back-to-org
link.
-}
homeLink : String -> String -> Html msg
homeLink url label =
    Styled.a [ css (navLinkS ++ homeLinkS), href url ] [ Styled.text label ]


{-| A plain dropdown menu link: `a[href=url][label]`.
-}
menuItem : String -> String -> Html msg
menuItem url label =
    Styled.a [ css menuLinkS, href url ] [ Styled.text label ]


{-| An accented dropdown menu link. Argument order: `url`, `label`.
-}
menuItemAccent : String -> String -> Html msg
menuItemAccent url label =
    Styled.a [ css (menuLinkS ++ [ Css.color Style.accent, Css.fontWeight (Css.int 600) ]), href url ] [ Styled.text label ]


{-| A dropdown menu link with an `fx`-accented label and a trailing arrow:

    a[href=url][ span.fx[label] " →" ]

-}
menuItemFx : String -> String -> Html msg
menuItemFx url label =
    Styled.a [ css menuLinkS, href url ]
        [ Styled.span [ css [ Css.color Style.accent ] ] [ Styled.text label ]
        , Styled.text " →"
        ]


{-| The "components" hover submenu: `span.dropdown` wrapping a `button.toggle`
and a `span.menu` of items. Hover-visible via the global `:hover` rule.
-}
dropdown : { toggle : String, items : List (Html msg) } -> Html msg
dropdown config =
    Styled.span [ css dropdownS ]
        [ Styled.button [ css toggleS, attribute "aria-haspopup" "true" ] [ Styled.text config.toggle ]
        , Styled.span [ css menuS, attribute "role" "menu" ] config.items
        ]
