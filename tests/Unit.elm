module Unit exposing (..)

import Axioms exposing (..)
import Css
import Expect exposing (Expectation)
import Fuzz exposing (Fuzzer, int, list, string)
import Test exposing (..)


type alias Msg =
    {}


blank : Blank Msg
blank =
    Blank {} []


harmonics : Harmonics Msg
harmonics =
    Harmonics blank []


registerBaseEm : Test
registerBaseEm =
    let
        expected =
            []
    in
    Test.test "registerBase works for em"
        (\_ ->
            Expect.equal
                (Harmonics blank expected)
                (registerHarmonics 1.5 blank)
        )


registerMeasureCh : Test
registerMeasureCh =
    let
        expected =
            []
    in
    Test.test "registerMeasure works for ch"
        (\_ ->
            Expect.equal
                (Measure
                    harmonics
                    defaultMeasureExceptionSelectors
                )
                (registerMeasure 60)
        )
