import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Set.Finite.Basic
import Submission

set_option autoImplicit false

theorem primes_of_form_p_sq_plus_n_q_sq (n : ℕ) (hn : 0 < n)
    (hmod : n % 6 = 0 ∨ n % 6 = 4) :
    Set.Infinite
      {r : ℕ | Nat.Prime r ∧ ∃ p q : ℕ, Nat.Prime p ∧ Nat.Prime q ∧ r = p ^ 2 + n * q ^ 2} := by
  exact Submission.primes_of_form_p_sq_plus_n_q_sq n hn hmod
