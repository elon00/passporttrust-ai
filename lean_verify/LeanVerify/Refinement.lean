import LeanVerify.Correctness
namespace LeanVerify
def passporttrust_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (passporttrust_aiExecute passporttrust_aiInitNode 101 5 true).isSome = true := by decide
example : passporttrust_aiExecute passporttrust_aiInitNode 101 5 false = none := by decide
example : passporttrust_aiExecute { passporttrust_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
