import LeanVerify.Invariants
namespace LeanVerify
theorem trialx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : trialxMint st amt val = none := by
  simp [trialxMint, hLock]

theorem trialx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * trialxUnitCostWei) : trialxMint st amt val = none := by
  unfold trialxMint
  simp [Nat.not_le_of_lt hUnder]

theorem trialx_zero_owner_rejected (st : ContractState) :
    trialxAcceptOwner st 0 = none := by
  simp [trialxAcceptOwner]
end LeanVerify
