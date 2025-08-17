module Example exposing (..)

import Expect exposing (Expectation)
import Fuzz exposing (Fuzzer, int, list, string)
import Test exposing (..)

import Axioms exposing (..)

import Css

registerBaseEm : Test
registerBaseEm =
    Test.test "registerBase works for em"
        (\_ -> 
            Expect.equal [Css.property "--s0" "1em"] (registerBase (Css.em 1) [])
        )

registerMeasureCh : Test
registerMeasureCh =
    Test.test "registerMeasure works for ch"
        (\_ -> 
            Expect.equal [Css.property "--measure" "60ch"] (registerMeasure (Css.ch 60) [])
        )
