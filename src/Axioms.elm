module Axioms exposing (apply, registerHarmonics, registerMeasure)

import Css
import Css.Global
import Html.Styled as Styled


type alias Selector =
    List Css.Style -> Css.Global.Snippet


type Blank msg
    = Blank msg (List Css.Global.Snippet)


type Harmonics msg
    = Harmonics (Blank msg) (List Css.Global.Snippet)


type Measures msg
    = Measures (Harmonics msg) (List Css.Global.Snippet)



-- TODO: Finish


registerHarmonics : Float -> Blank msg -> Harmonics msg
registerHarmonics base ((Blank _ inSnippets) as blank) =
    let
        ratio =
            String.fromFloat base

        varProps =
            List.map
                (\n ->
                    let
                        tos =
                            String.fromInt n
                    in
                    Css.property
                        ("--s" ++ tos)
                        ("calc(1rem * pow(" ++ ratio ++ ", " ++ tos ++ "))")
                )
                [ 0, 1, 2, 3, 4, 5 ]

        snippet =
            Css.Global.selector
                "*"
                varProps
    in
    Harmonics blank (snippet :: inSnippets)


registerMeasure : Int -> List Selector -> Harmonics msg -> Measures msg
registerMeasure base exceptions ((Harmonics _ inSnippets) as measures) =
    let
        varProp =
            Css.property
                "--measure"
                (String.fromInt base ++ "ch")

        measureAxiom =
            Css.Global.selector
                "*"
                [ varProp ]

        maxInlineSizeAxiom =
            Css.Global.everything [ Css.property "max-inline-size" "var(--measure)" ]

        maxInlineSizeExceptions =
            Css.Global.each
                exceptions
                [ Css.property "max-inline-size" "none" ]

        snippets =
            [ measureAxiom, maxInlineSizeAxiom, maxInlineSizeExceptions ]
    in
    Measures measures (snippets ++ inSnippets)


apply : Measures msg -> Styled.Html msg
apply (Measures _ snippets) =
    let
        foo =
            Blank {} []
                |> registerHarmonics 1.5
                |> registerMeasure 60 [ Css.Global.selector "div" ]
    in
    Css.Global.global snippets
