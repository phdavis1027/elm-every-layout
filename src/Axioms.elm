module Axioms exposing (registerHarmonics, variable, registerMeasure)

import Css
import Css.Global

variable : String -> Css.Calc compat -> Css.Style
variable k v =
    Css.property ("--" ++ k) v.value


-- TODO: Finish
registerHarmonics : Float -> List Css.Style -> List Css.Style
registerHarmonics base inp =
    let 
        ratio = String.fromFloat base
    in
    (List.map 
        (\n -> 
            let 
                tos = String.fromInt n
            in
            Css.property
                ("--s" ++ tos)
                ("calc(1rem * pow(" ++ ratio ++ ", " ++  tos ++ "))")
        )
        [0, 1, 2, 3, 4, 5]
    ) ++ inp

registerMeasure : Css.Calc compat -> List Css.Style -> List Css.Style
registerMeasure measure inp =
    (variable "measure" measure) :: inp 
    
collectToRoot : List Css.Style -> Css.Global.Snippet
collectToRoot styles =
    Css.Global.selector "::root" styles

