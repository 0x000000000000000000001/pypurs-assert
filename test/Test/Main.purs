module Test.Main where

import Prelude

import Effect (Effect)
import Effect.Exception (throw)
import Effect.Unsafe (unsafePerformEffect)
import Test.Assert (assert, assert', assertEqual, assertFalse, assertThrows)

main :: Effect Unit
main = do
  assert true
  assert' "should hold" (2 + 2 == 4)
  assertFalse false
  assertEqual { actual: [ 1, 2, 3 ], expected: [ 1, 2, 3 ] }
  assertThrows \_ -> unsafePerformEffect (throw "expected failure")
