import Std

namespace SubsumOverwrite

def overwrite (reserved : Nat → Bool) (replacement original : Nat → Bool) :
    Nat → Bool :=
  fun n => if reserved n then replacement n else original n

theorem overwrite_injective_on_fixed
    (reserved : Nat → Bool) (fixed replacement : Nat → Bool) :
    Function.Injective (fun original : {e : Nat → Bool //
      ∀ n, reserved n = true → e n = fixed n} =>
        overwrite reserved replacement original.val) := by
  intro x y h
  apply Subtype.ext
  funext n
  cases hbit : reserved n with
  | false =>
    have hn := congrFun h n
    simpa [overwrite, hbit] using hn
  | true =>
    exact (x.property n hbit).trans (y.property n hbit).symm

theorem overwrite_product_injective
    (reserved fixed : Nat → Bool) :
    Function.Injective (fun pair :
      ({e : Nat → Bool // ∀ n, reserved n = true → e n = fixed n} ×
       {d : Nat → Bool // ∀ n, reserved n = false → d n = false}) =>
        overwrite reserved pair.2.val pair.1.val) := by
  intro x y h
  apply Prod.ext
  · apply Subtype.ext
    funext n
    cases hbit : reserved n with
    | false =>
      have hn := congrFun h n
      simpa [overwrite, hbit] using hn
    | true =>
      exact (x.1.property n hbit).trans (y.1.property n hbit).symm
  · apply Subtype.ext
    funext n
    cases hbit : reserved n with
    | false =>
      exact (x.2.property n hbit).trans (y.2.property n hbit).symm
    | true =>
      have hn := congrFun h n
      simpa [overwrite, hbit] using hn

#print axioms overwrite_injective_on_fixed
#print axioms overwrite_product_injective

end SubsumOverwrite
