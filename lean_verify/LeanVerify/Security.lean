import LeanVerify.Invariants
namespace LeanVerify
theorem gridz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gridzMint st amt val = none := by
  simp [gridzMint, hLock]

theorem gridz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gridzUnitCostWei) : gridzMint st amt val = none := by
  unfold gridzMint
  simp [Nat.not_le_of_lt hUnder]

theorem gridz_zero_owner_rejected (st : ContractState) :
    gridzAcceptOwner st 0 = none := by
  simp [gridzAcceptOwner]
end LeanVerify
