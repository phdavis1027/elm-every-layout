module Axioms exposing (registerBase, variable, registerMeasure)

import Html.Styled as Styled
import Css
import Css.Global

variable : String -> Css.Calc compat -> Css.Style
variable k v =
    Css.property ("--" ++ k) v.value

registerBase : Css.Calc compat -> List Css.Style -> List Css.Style
registerBase base inp =
    (variable "s0" base) :: inp

registerMeasure : Css.Calc compat -> List Css.Style -> List Css.Style
registerMeasure measure inp =
    (variable "measure" measure) :: inp 
    
collectToRoot : List Css.Style -> Css.Global.Snippet
collectToRoot styles =
    Css.Global.selector "::root" styles

