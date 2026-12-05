import LeanVerify.Invariants
namespace LeanVerify
theorem bch_micropay_streaming_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_micropay_streaming_aiMint st amt val = none := by
  simp [bch_micropay_streaming_aiMint, hLock]

theorem bch_micropay_streaming_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_micropay_streaming_aiUnitCostWei) : bch_micropay_streaming_aiMint st amt val = none := by
  unfold bch_micropay_streaming_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_micropay_streaming_ai_zero_owner_rejected (st : ContractState) :
    bch_micropay_streaming_aiAcceptOwner st 0 = none := by
  simp [bch_micropay_streaming_aiAcceptOwner]
end LeanVerify
