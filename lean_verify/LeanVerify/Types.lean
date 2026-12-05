-- Grounded in bch-micropay-streaming-ai (contracts/BCHSTREAMProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_micropay_streaming_aiUnitCostWei : Nat := 100000
def bch_micropay_streaming_aiMaxCap : Nat := 10000
def bch_micropay_streaming_aiDecimals : Nat := 9
inductive BchMicropayStreamingAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
