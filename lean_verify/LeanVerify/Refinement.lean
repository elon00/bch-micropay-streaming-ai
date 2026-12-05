import LeanVerify.Correctness
namespace LeanVerify
def bch_micropay_streaming_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_micropay_streaming_aiMint bch_micropay_streaming_aiInit 2 (2 * bch_micropay_streaming_aiUnitCostWei)).isSome = true := by decide
example : bch_micropay_streaming_aiMint { bch_micropay_streaming_aiInit with locked := 2 } 1 bch_micropay_streaming_aiUnitCostWei = none := by decide
example : bch_micropay_streaming_aiAcceptOwner bch_micropay_streaming_aiInit 0 = none := by decide
end LeanVerify
