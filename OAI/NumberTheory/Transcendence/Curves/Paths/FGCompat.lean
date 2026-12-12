module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# Compatibility for the port to Mathlib v4.36.0

Mathlib now defines `FundamentalGroup X x` as the endomorphism monoid structure `End`, which is no
longer definitionally the type of path classes `Path.Homotopic.Quotient x x`. These lemmas convert
between the two (added for the port; not part of openai/math).
-/

@[expose] public section

namespace FundamentalGroup

variable {X : Type*} [TopologicalSpace X] {x : X}

@[simp] theorem toPath_fromPath' (p : Path.Homotopic.Quotient x x) :
    (fromPath p : FundamentalGroup X x).toPath = p := rfl

@[simp] theorem fromPath_toPath' (p : FundamentalGroup X x) : fromPath p.toPath = p := rfl

theorem toPath_mul' (p q : FundamentalGroup X x) :
    (p * q).toPath = q.toPath.trans p.toPath := rfl

@[simp] theorem toPath_one' : (1 : FundamentalGroup X x).toPath = Path.Homotopic.Quotient.refl x :=
  rfl

theorem toPath_inv' (p : FundamentalGroup X x) : p⁻¹.toPath = p.toPath.symm := rfl

/-- Path classes as loops, so that code written for the old definitional equality still elaborates. -/
instance instCoePathQuotient : Coe (Path.Homotopic.Quotient x x) (FundamentalGroup X x) :=
  ⟨fromPath⟩

theorem fromPath_trans' (p q : Path.Homotopic.Quotient x x) :
    (fromPath (p.trans q) : FundamentalGroup X x) = fromPath q * fromPath p := rfl

@[simp] theorem fromPath_refl' :
    (fromPath (Path.Homotopic.Quotient.refl x) : FundamentalGroup X x) = 1 := rfl

end FundamentalGroup
