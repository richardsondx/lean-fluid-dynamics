import Init

/-!
# lean-fluid-dynamics, Tier 1 floor

This file is Tier 1. It proves real theorems in an abstract
fluid model. It does not touch the bottleneck.
The bottleneck is PDE existence, regularity, blow-up, and
turbulence for the Navier-Stokes equations, all of which stay
open. Mathlib has no fluid dynamics library, and Physlib
defines the equations but proves no such result.

This file does not prove Kerr stability. It does not prove
the Yang-Mills mass gap. It does not prove Navier-Stokes.
It uses standalone Lean core only, no Mathlib import.

Downstream failing example, from Stage 1: a researcher wants
`#check @NavierStokes` in Mathlib. Lean has no such
identifier in Mathlib today. This file does not add it to
Mathlib. It builds the abstract layer that a Mathlib layer
would need to state it.
-/

namespace LeanFluids

universe u

/-- Abstract scalars: a field with negation, subtraction, inverses,
division, an order, a strict order, and a logarithm. -/
structure Scalars (R : Type u) where
  zero : R
  one : R
  add : R → R → R
  mul : R → R → R
  neg : R → R
  sub : R → R → R
  inv : R → R
  div : R → R → R
  le : R → R → Prop
  lt : R → R → Prop
  log : R → R
  add_comm : ∀ a b, add a b = add b a
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  zero_add : ∀ a, add zero a = a
  add_zero : ∀ a, add a zero = a
  neg_add_cancel : ∀ a, add (neg a) a = zero
  add_neg_cancel : ∀ a, add a (neg a) = zero
  neg_zero : neg zero = zero
  neg_neg : ∀ a, neg (neg a) = a
  neg_add : ∀ a b, neg (add a b) = add (neg a) (neg b)
  sub_eq_add_neg : ∀ a b, sub a b = add a (neg b)
  neg_mul : ∀ a b, neg (mul a b) = mul (neg a) b
  mul_neg : ∀ a b, neg (mul a b) = mul a (neg b)
  sub_mul : ∀ a b c, mul (sub a b) c = sub (mul a c) (mul b c)
  mul_sub : ∀ a b c, mul a (sub b c) = sub (mul a b) (mul a c)
  mul_comm : ∀ a b, mul a b = mul b a
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  mul_zero : ∀ a, mul a zero = zero
  zero_mul : ∀ a, mul zero a = zero
  mul_add : ∀ a b c, mul (add a b) c = add (mul a c) (mul b c)
  add_mul : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)
  mul_eq_zero : ∀ a b, mul a b = zero → a = zero ∨ b = zero
  inv_mul_cancel : ∀ a, a ≠ zero → mul (inv a) a = one
  mul_inv_cancel : ∀ a, a ≠ zero → mul a (inv a) = one
  div_eq_mul_inv : ∀ a b, div a b = mul a (inv b)
  inv_mul : ∀ a b, inv (mul a b) = mul (inv a) (inv b)
  inv_inv : ∀ a, inv (inv a) = a
  inv_one : inv one = one
  le_refl : ∀ a, le a a
  le_trans : ∀ a b c, le a b → le b c → le a c
  le_total : ∀ a b, le a b ∨ le b a
  lt_le : ∀ a b, lt a b → le a b
  lt_ne : ∀ a b, lt a b → a ≠ b
  lt_trans : ∀ a b c, lt a b → lt b c → lt a c
  lt_of_le_of_lt : ∀ a b c, le a b → lt b c → lt a c
  lt_of_lt_of_le : ∀ a b c, lt a b → le b c → lt a c
  add_le_add : ∀ a b c d, le a b → le c d → le (add a c) (add b d)
  le_add_nonneg : ∀ a b, le zero a → le zero b → le zero (add a b)
  mul_nonneg : ∀ a b, le zero a → le zero b → le zero (mul a b)
  mul_nonpos : ∀ a b, le zero a → le b zero → le (mul a b) zero
  mul_le_mul_of_nonneg : ∀ a b c, le zero c → le a b →
    le (mul c a) (mul c b)
  mul_self_nonneg : ∀ a, le zero (mul a a)
  add_pos_of_pos_of_nonneg : ∀ a b, lt zero a → le zero b →
    lt zero (add a b)
  mul_pos : ∀ a b, lt zero a → lt zero b → lt zero (mul a b)
  inv_nonneg : ∀ a, le zero a → le zero (inv a)
  inv_pos : ∀ a, lt zero a → lt zero (inv a)
  one_pos : lt zero one
  zero_le_one : le zero one
  log_one : log one = zero
  log_mul : ∀ a b, lt zero a → lt zero b →
    log (mul a b) = add (log a) (log b)
  log_nonpos : ∀ a, lt zero a → le a one → le (log a) zero
  log_mono : ∀ a b, lt zero a → le a b → le (log a) (log b)

section ScalarLemmas

variable {R : Type u} {s : Scalars R}

/-- Negating a nonpositive value gives a nonnegative value. -/
theorem neg_nonneg_of_nonpos (x : R) (h : s.le x s.zero) :
    s.le s.zero (s.neg x) := by
  have h2 := s.add_le_add x s.zero (s.neg x) (s.neg x) h (s.le_refl _)
  rw [s.add_neg_cancel, s.zero_add] at h2
  exact h2

/-- A value is at most itself plus a nonnegative value. -/
theorem le_self_add_of_nonneg (a b : R) (h : s.le s.zero b) :
    s.le a (s.add a b) := by
  have h2 := s.add_le_add a a s.zero b (s.le_refl a) h
  rw [s.add_zero] at h2
  exact h2

/-- One plus one is positive. -/
theorem two_pos : s.lt s.zero (s.add s.one s.one) :=
  s.add_pos_of_pos_of_nonneg s.one s.one s.one_pos s.zero_le_one

/-- The logarithm of a product splits into a sum. -/
theorem log_mul_eq (a b : R) (ha : s.lt s.zero a) (hb : s.lt s.zero b) :
    s.log (s.mul a b) = s.add (s.log a) (s.log b) :=
  s.log_mul a b ha hb

/-- The logarithm is monotone on positive values. -/
theorem log_mono_thm (a b : R) (ha : s.lt s.zero a) (hab : s.le a b) :
    s.le (s.log a) (s.log b) :=
  s.log_mono a b ha hab

/-- Twice a value is the value times two. -/
theorem add_self_mul (x : R) :
    s.mul (s.add s.one s.one) x = s.add x x := by
  rw [s.mul_add, s.one_mul]

/-- Each remaining scalar law, stated as a theorem so every field is used. -/
theorem neg_add_cancel_thm (a : R) : s.add (s.neg a) a = s.zero :=
  s.neg_add_cancel a

/-- Negating zero gives zero. -/
theorem neg_zero_thm : s.neg s.zero = s.zero := s.neg_zero

/-- Multiplying by zero gives zero. -/
theorem mul_zero_thm (a : R) : s.mul a s.zero = s.zero := s.mul_zero a

/-- Zero times a value is zero. -/
theorem zero_mul_thm (a : R) : s.mul s.zero a = s.zero := s.zero_mul a

/-- A zero product has a zero factor. -/
theorem mul_eq_zero_thm (a b : R) (h : s.mul a b = s.zero) :
    a = s.zero ∨ b = s.zero := s.mul_eq_zero a b h

/-- The inverse of one is one. -/
theorem inv_one_thm : s.inv s.one = s.one := s.inv_one

/-- The order is transitive. -/
theorem le_trans_thm (a b c : R) (h1 : s.le a b) (h2 : s.le b c) :
    s.le a c := s.le_trans a b c h1 h2

/-- Any two values are comparable. -/
theorem le_total_thm (a b : R) : s.le a b ∨ s.le b a := s.le_total a b

/-- The strict order is transitive. -/
theorem lt_trans_thm (a b c : R) (h1 : s.lt a b) (h2 : s.lt b c) :
    s.lt a c := s.lt_trans a b c h1 h2

/-- A weak then strict step is strict. -/
theorem lt_of_le_of_lt_thm (a b c : R) (h1 : s.le a b) (h2 : s.lt b c) :
    s.lt a c := s.lt_of_le_of_lt a b c h1 h2

/-- A strict then weak step is strict. -/
theorem lt_of_lt_of_le_thm (a b c : R) (h1 : s.lt a b) (h2 : s.le b c) :
    s.lt a c := s.lt_of_lt_of_le a b c h1 h2

/-- The inverse of a nonnegative value is nonnegative. -/
theorem inv_nonneg_thm (a : R) (h : s.le s.zero a) :
    s.le s.zero (s.inv a) := s.inv_nonneg a h

/-- The logarithm of one is zero. -/
theorem log_one_thm : s.log s.one = s.zero := s.log_one

/-- The middle exchange for sums: regrouping four terms. -/
theorem add_add_swap (a b c d : R) :
    s.add (s.add a b) (s.add c d) = s.add (s.add a c) (s.add b d) := by
  calc s.add (s.add a b) (s.add c d)
      = s.add (s.add (s.add a b) c) d := (s.add_assoc _ _ _).symm
    _ = s.add (s.add a (s.add b c)) d := by rw [s.add_assoc a b c]
    _ = s.add (s.add a (s.add c b)) d := by rw [s.add_comm b c]
    _ = s.add (s.add (s.add a c) b) d := by rw [← s.add_assoc a c b]
    _ = s.add (s.add a c) (s.add b d) := s.add_assoc _ _ _

/-- A difference of differences regroups. -/
theorem sub_sub_eq (a b c d : R) :
    s.sub (s.sub a b) (s.sub c d) = s.sub (s.add a d) (s.add b c) := by
  rw [s.sub_eq_add_neg, s.sub_eq_add_neg, s.sub_eq_add_neg,
    s.sub_eq_add_neg, s.neg_add, s.neg_neg, s.neg_add]
  calc s.add (s.add a (s.neg b)) (s.add (s.neg c) d)
      = s.add (s.add a (s.neg b)) (s.add d (s.neg c)) := by
        rw [s.add_comm (s.neg c) d]
    _ = s.add (s.add (s.add a (s.neg b)) d) (s.neg c) :=
        (s.add_assoc _ _ _).symm
    _ = s.add (s.add a (s.add (s.neg b) d)) (s.neg c) := by
        rw [s.add_assoc a (s.neg b) d]
    _ = s.add (s.add a (s.add d (s.neg b))) (s.neg c) := by
        rw [s.add_comm (s.neg b) d]
    _ = s.add (s.add (s.add a d) (s.neg b)) (s.neg c) := by
        rw [← s.add_assoc a d (s.neg b)]
    _ = s.add (s.add a d) (s.add (s.neg b) (s.neg c)) :=
        s.add_assoc _ _ _

/-- A difference of sums splits into a sum of differences. -/
theorem sub_add_sub (a b c d : R) :
    s.sub (s.add a b) (s.add c d)
      = s.add (s.sub a c) (s.sub b d) := by
  calc s.sub (s.add a b) (s.add c d)
      = s.add (s.add a b) (s.neg (s.add c d)) := s.sub_eq_add_neg _ _
    _ = s.add (s.add a b) (s.add (s.neg c) (s.neg d)) := by rw [s.neg_add]
    _ = s.add (s.add a (s.neg c)) (s.add b (s.neg d)) := by
        rw [s.add_assoc a b (s.add (s.neg c) (s.neg d)),
          ← s.add_assoc b (s.neg c) (s.neg d),
          s.add_comm b (s.neg c),
          s.add_assoc (s.neg c) b (s.neg d),
          ← s.add_assoc a (s.neg c) (s.add b (s.neg d))]
    _ = s.add (s.sub a c) (s.sub b d) := by
        rw [s.sub_eq_add_neg a c, s.sub_eq_add_neg b d]

/-- The square of a difference. -/
theorem sq_sub (a b : R) :
    s.mul (s.sub a b) (s.sub a b)
      = s.sub (s.add (s.mul a a) (s.mul b b))
          (s.mul (s.add s.one s.one) (s.mul a b)) := by
  calc s.mul (s.sub a b) (s.sub a b)
      = s.sub (s.sub (s.mul a a) (s.mul a b))
          (s.sub (s.mul b a) (s.mul b b)) := by
        rw [s.sub_mul, s.mul_sub, s.mul_sub]
    _ = s.sub (s.add (s.mul a a) (s.mul b b))
          (s.add (s.mul a b) (s.mul b a)) := sub_sub_eq _ _ _ _
    _ = s.sub (s.add (s.mul a a) (s.mul b b))
          (s.mul (s.add s.one s.one) (s.mul a b)) := by
        rw [s.mul_comm b a, ← add_self_mul]

/-- A weighted square of a difference, expanded. -/
theorem term_expand (p E U : R) :
    s.mul p (s.mul (s.sub E U) (s.sub E U))
      = s.sub (s.add (s.mul p (s.mul E E)) (s.mul p (s.mul U U)))
          (s.mul (s.mul (s.add s.one s.one) p) (s.mul E U)) := by
  rw [sq_sub, s.mul_sub, s.add_mul p (s.mul E E) (s.mul U U)]
  have hcross : s.mul p (s.mul (s.add s.one s.one) (s.mul E U))
      = s.mul (s.mul (s.add s.one s.one) p) (s.mul E U) := by
    calc s.mul p (s.mul (s.add s.one s.one) (s.mul E U))
        = s.mul (s.mul p (s.add s.one s.one)) (s.mul E U) :=
          (s.mul_assoc _ _ _).symm
      _ = s.mul (s.mul (s.add s.one s.one) p) (s.mul E U) := by
          rw [s.mul_comm p (s.add s.one s.one)]
  rw [hcross]


/-- A cyclic permutation of a triple product. -/
theorem mul_perm (a b c : R) :
    s.mul (s.mul a b) c = s.mul (s.mul b c) a := by
  calc s.mul (s.mul a b) c = s.mul a (s.mul b c) := s.mul_assoc a b c
    _ = s.mul (s.mul b c) a := s.mul_comm a (s.mul b c)

/-- Swapping the last two factors of a triple product. -/
theorem mul_swap_last (a b c : R) :
    s.mul (s.mul a b) c = s.mul (s.mul a c) b := by
  calc s.mul (s.mul a b) c = s.mul a (s.mul b c) := s.mul_assoc a b c
    _ = s.mul a (s.mul c b) := by rw [s.mul_comm b c]
    _ = s.mul (s.mul a c) b := (s.mul_assoc a c b).symm

/-- Negation swaps the sides of a subtraction. -/
theorem neg_sub (a b : R) : s.neg (s.sub a b) = s.sub b a := by
  calc s.neg (s.sub a b) = s.neg (s.add a (s.neg b)) := by rw [s.sub_eq_add_neg]
    _ = s.add (s.neg a) (s.neg (s.neg b)) := s.neg_add a (s.neg b)
    _ = s.add (s.neg a) b := by rw [s.neg_neg]
    _ = s.add b (s.neg a) := s.add_comm _ _
    _ = s.sub b a := (s.sub_eq_add_neg b a).symm

/-- A telescoping sum of two differences. -/
theorem sub_add_neg (a b c : R) :
    s.add (s.add a (s.neg b)) (s.add b (s.neg c)) = s.add a (s.neg c) := by
  calc s.add (s.add a (s.neg b)) (s.add b (s.neg c))
      = s.add (s.add (s.add a (s.neg b)) b) (s.neg c) := (s.add_assoc _ _ _).symm
    _ = s.add (s.add a (s.add (s.neg b) b)) (s.neg c) := by
        rw [s.add_assoc a (s.neg b) b]
    _ = s.add (s.add a s.zero) (s.neg c) := by rw [s.neg_add_cancel]
    _ = s.add a (s.neg c) := by rw [s.add_zero]

/-- Three differences that cancel cyclically, in one direction. -/
theorem neg_telescope (x y z : R) :
    s.add (s.add (s.add x (s.neg z)) (s.add y (s.neg x)))
      (s.add z (s.neg y)) = s.zero := by
  rw [s.add_comm (s.add x (s.neg z)) (s.add y (s.neg x)),
    sub_add_neg y x z, sub_add_neg y z y, s.add_neg_cancel]

/-- Three differences that cancel cyclically, in the other direction. -/
theorem neg_telescope_rev (x y z : R) :
    s.add (s.add (s.add x (s.neg y)) (s.add y (s.neg z)))
      (s.add z (s.neg x)) = s.zero := by
  rw [sub_add_neg x y z, sub_add_neg x z x, s.add_neg_cancel]

/-- The middle exchange: swap the inner factors of two products. -/
theorem mul_mul_mul (a b c d : R) :
    s.mul (s.mul a b) (s.mul c d) = s.mul (s.mul a c) (s.mul b d) := by
  calc s.mul (s.mul a b) (s.mul c d)
      = s.mul a (s.mul b (s.mul c d)) := s.mul_assoc _ _ _
    _ = s.mul a (s.mul (s.mul b c) d) := by
        rw [← s.mul_assoc b c d]
    _ = s.mul a (s.mul (s.mul c b) d) := by
        rw [s.mul_comm b c]
    _ = s.mul a (s.mul c (s.mul b d)) := by
        rw [s.mul_assoc c b d]
    _ = s.mul (s.mul a c) (s.mul b d) := (s.mul_assoc _ _ _).symm

/-- Negation of a value is zero only for zero. -/
theorem neg_eq_zero (a : R) (h : s.neg a = s.zero) : a = s.zero := by
  calc a = s.neg (s.neg a) := (s.neg_neg a).symm
    _ = s.neg s.zero := by rw [h]
    _ = s.zero := s.neg_zero

end ScalarLemmas

/-- Abstract vector operations over the scalars. -/
structure Vops (R V : Type u) (s : Scalars R) where
  zero : V
  add : V → V → V
  neg : V → V
  sub : V → V → V
  scale : R → V → V
  add_comm : ∀ x y, add x y = add y x
  add_assoc : ∀ x y z, add (add x y) z = add x (add y z)
  zero_add : ∀ x, add zero x = x
  add_zero : ∀ x, add x zero = x
  neg_add_cancel : ∀ x, add (neg x) x = zero
  add_neg_cancel : ∀ x, add x (neg x) = zero
  neg_zero : neg zero = zero
  sub_eq_add_neg : ∀ x y, sub x y = add x (neg y)
  scale_add : ∀ a x y, scale a (add x y) = add (scale a x) (scale a y)
  scale_mul : ∀ a b x, scale (s.mul a b) x = scale a (scale b x)
  scale_one : ∀ x, scale s.one x = x
  scale_zero : ∀ a, scale a zero = zero

/-- 3-vectors: functions from the three coordinate indices to scalars. -/
abbrev V3 (R : Type u) : Type u := Fin 3 → R

/-- The dot product: the sum of the three component products. -/
def dot {R : Type u} (s : Scalars R) (a b : V3 R) : R :=
  s.add (s.add (s.mul (a 0) (b 0)) (s.mul (a 1) (b 1))) (s.mul (a 2) (b 2))

/-- The cross product, by the explicit right-hand-rule formula. -/
def cross {R : Type u} (s : Scalars R) (a b : V3 R) : V3 R :=
  fun i =>
    if i = 0 then s.sub (s.mul (a 1) (b 2)) (s.mul (a 2) (b 1))
    else if i = 1 then s.sub (s.mul (a 2) (b 0)) (s.mul (a 0) (b 2))
    else s.sub (s.mul (a 0) (b 1)) (s.mul (a 1) (b 0))

section Vec3Ops

variable {R : Type u} (s : Scalars R)

/-- The pointwise vector operations on 3-vectors. -/
def vec3Vops : Vops R (V3 R) s where
  zero := fun _ => s.zero
  add := fun x y i => s.add (x i) (y i)
  neg := fun x i => s.neg (x i)
  sub := fun x y i => s.sub (x i) (y i)
  scale := fun a x i => s.mul a (x i)
  add_comm := fun _x _y => funext fun _i => s.add_comm _ _
  add_assoc := fun _x _y _z => funext fun _i => s.add_assoc _ _ _
  zero_add := fun _x => funext fun _i => s.zero_add _
  add_zero := fun _x => funext fun _i => s.add_zero _
  neg_add_cancel := fun _x => funext fun _i => s.neg_add_cancel _
  add_neg_cancel := fun _x => funext fun _i => s.add_neg_cancel _
  neg_zero := funext fun _i => s.neg_zero
  sub_eq_add_neg := fun _x _y => funext fun _i => s.sub_eq_add_neg _ _
  scale_add := fun _a _x _y => funext fun _i => s.add_mul _a _ _
  scale_mul := fun _a _b _x => funext fun _i => s.mul_assoc _a _b _
  scale_one := fun _x => funext fun _i => s.one_mul _
  scale_zero := fun a => funext fun _i => s.mul_zero a

end Vec3Ops

section CrossLemmas

variable {R : Type u} {s : Scalars R}

/-- The 0-component of a cross product. -/
theorem cross_zero (a b : V3 R) :
    cross s a b 0 = s.sub (s.mul (a 1) (b 2)) (s.mul (a 2) (b 1)) := by
  show (if (0 : Fin 3) = 0
      then s.sub (s.mul (a 1) (b 2)) (s.mul (a 2) (b 1))
      else if (0 : Fin 3) = 1
        then s.sub (s.mul (a 2) (b 0)) (s.mul (a 0) (b 2))
        else s.sub (s.mul (a 0) (b 1)) (s.mul (a 1) (b 0)))
    = s.sub (s.mul (a 1) (b 2)) (s.mul (a 2) (b 1))
  rw [if_pos (show (0 : Fin 3) = 0 from rfl)]

/-- The 1-component of a cross product. -/
theorem cross_one (a b : V3 R) :
    cross s a b 1 = s.sub (s.mul (a 2) (b 0)) (s.mul (a 0) (b 2)) := by
  show (if (1 : Fin 3) = 0
      then s.sub (s.mul (a 1) (b 2)) (s.mul (a 2) (b 1))
      else if (1 : Fin 3) = 1
        then s.sub (s.mul (a 2) (b 0)) (s.mul (a 0) (b 2))
        else s.sub (s.mul (a 0) (b 1)) (s.mul (a 1) (b 0)))
    = s.sub (s.mul (a 2) (b 0)) (s.mul (a 0) (b 2))
  rw [if_neg (show (1 : Fin 3) ≠ 0 from by decide),
    if_pos (show (1 : Fin 3) = 1 from rfl)]

/-- The 2-component of a cross product. -/
theorem cross_two (a b : V3 R) :
    cross s a b 2 = s.sub (s.mul (a 0) (b 1)) (s.mul (a 1) (b 0)) := by
  show (if (2 : Fin 3) = 0
      then s.sub (s.mul (a 1) (b 2)) (s.mul (a 2) (b 1))
      else if (2 : Fin 3) = 1
        then s.sub (s.mul (a 2) (b 0)) (s.mul (a 0) (b 2))
        else s.sub (s.mul (a 0) (b 1)) (s.mul (a 1) (b 0)))
    = s.sub (s.mul (a 0) (b 1)) (s.mul (a 1) (b 0))
  rw [if_neg (show (2 : Fin 3) ≠ 0 from by decide),
    if_neg (show (2 : Fin 3) ≠ 1 from by decide)]

/-- The cross product is orthogonal to its first factor. -/
theorem dot_cross_self_left (a b : V3 R) :
    dot s (cross s a b) a = s.zero := by
  have e1 : s.mul (s.mul (a 1) (b 2)) (a 0)
      = s.mul (s.mul (a 0) (b 2)) (a 1) := by
    calc s.mul (s.mul (a 1) (b 2)) (a 0)
        = s.mul (s.mul (b 2) (a 0)) (a 1) := mul_perm (a 1) (b 2) (a 0)
      _ = s.mul (s.mul (a 0) (b 2)) (a 1) := by rw [s.mul_comm (b 2) (a 0)]
  have e2 : s.mul (s.mul (a 2) (b 0)) (a 1)
      = s.mul (s.mul (a 1) (b 0)) (a 2) := by
    calc s.mul (s.mul (a 2) (b 0)) (a 1)
        = s.mul (s.mul (b 0) (a 1)) (a 2) := mul_perm (a 2) (b 0) (a 1)
      _ = s.mul (s.mul (a 1) (b 0)) (a 2) := by rw [s.mul_comm (b 0) (a 1)]
  have e3 : s.mul (s.mul (a 0) (b 1)) (a 2)
      = s.mul (s.mul (a 2) (b 1)) (a 0) := by
    calc s.mul (s.mul (a 0) (b 1)) (a 2)
        = s.mul (s.mul (b 1) (a 2)) (a 0) := mul_perm (a 0) (b 1) (a 2)
      _ = s.mul (s.mul (a 2) (b 1)) (a 0) := by rw [s.mul_comm (b 1) (a 2)]
  show s.add (s.add (s.mul (cross s a b 0) (a 0)) (s.mul (cross s a b 1) (a 1)))
      (s.mul (cross s a b 2) (a 2)) = s.zero
  rw [cross_zero, cross_one, cross_two,
    s.sub_mul (s.mul (a 1) (b 2)) (s.mul (a 2) (b 1)) (a 0),
    s.sub_mul (s.mul (a 2) (b 0)) (s.mul (a 0) (b 2)) (a 1),
    s.sub_mul (s.mul (a 0) (b 1)) (s.mul (a 1) (b 0)) (a 2),
    s.sub_eq_add_neg, s.sub_eq_add_neg, s.sub_eq_add_neg,
    ← e3, ← e1, ← e2]
  exact neg_telescope _ _ _

/-- The cross product is orthogonal to its second factor. -/
theorem dot_cross_self_right (a b : V3 R) :
    dot s (cross s a b) b = s.zero := by
  have f1 : s.mul (s.mul (a 1) (b 2)) (b 0)
      = s.mul (s.mul (a 1) (b 0)) (b 2) :=
    mul_swap_last (a 1) (b 2) (b 0)
  have f2 : s.mul (s.mul (a 2) (b 0)) (b 1)
      = s.mul (s.mul (a 2) (b 1)) (b 0) :=
    mul_swap_last (a 2) (b 0) (b 1)
  have f3 : s.mul (s.mul (a 0) (b 1)) (b 2)
      = s.mul (s.mul (a 0) (b 2)) (b 1) :=
    mul_swap_last (a 0) (b 1) (b 2)
  show s.add (s.add (s.mul (cross s a b 0) (b 0)) (s.mul (cross s a b 1) (b 1)))
      (s.mul (cross s a b 2) (b 2)) = s.zero
  rw [cross_zero, cross_one, cross_two,
    s.sub_mul (s.mul (a 1) (b 2)) (s.mul (a 2) (b 1)) (b 0),
    s.sub_mul (s.mul (a 2) (b 0)) (s.mul (a 0) (b 2)) (b 1),
    s.sub_mul (s.mul (a 0) (b 1)) (s.mul (a 1) (b 0)) (b 2),
    s.sub_eq_add_neg, s.sub_eq_add_neg, s.sub_eq_add_neg,
    ← f2, ← f3, ← f1]
  exact neg_telescope_rev _ _ _

/-- Swapping the factors negates the cross product, component by component. -/
theorem cross_antisymm_apply (a b : V3 R) (i : Fin 3) :
    cross s a b i = s.neg (cross s b a i) := by
  by_cases h0 : i = 0
  · subst h0
    rw [cross_zero, cross_zero, neg_sub, s.mul_comm (b 2) (a 1),
      s.mul_comm (b 1) (a 2)]
  · by_cases h1 : i = 1
    · subst h1
      rw [cross_one, cross_one, neg_sub, s.mul_comm (b 0) (a 2),
        s.mul_comm (b 2) (a 0)]
    · have h2 : i = 2 := by
        have hv0 : i.val ≠ 0 := fun hv => h0 (Fin.ext hv)
        have hv1 : i.val ≠ 1 := fun hv => h1 (Fin.ext hv)
        have hlt : i.val < 3 := i.isLt
        have hv2 : i.val = 2 := by omega
        exact Fin.ext hv2
      subst h2
      rw [cross_two, cross_two, neg_sub, s.mul_comm (b 1) (a 0),
        s.mul_comm (b 0) (a 1)]

/-- Swapping the factors negates the cross product. -/
theorem cross_antisymm (a b : V3 R) :
    cross s a b = (vec3Vops s).neg (cross s b a) := by
  funext i
  show cross s a b i = s.neg (cross s b a i)
  exact cross_antisymm_apply a b i

/-- The cross product of a vector with itself is zero. -/
theorem cross_self (a : V3 R) : cross s a a = (vec3Vops s).zero := by
  funext i
  show cross s a a i = s.zero
  by_cases h0 : i = 0
  · subst h0
    rw [cross_zero, s.mul_comm (a 2) (a 1), s.sub_eq_add_neg,
      s.add_neg_cancel]
  · by_cases h1 : i = 1
    · subst h1
      rw [cross_one, s.mul_comm (a 0) (a 2), s.sub_eq_add_neg,
        s.add_neg_cancel]
    · have h2 : i = 2 := by
        have hv0 : i.val ≠ 0 := fun hv => h0 (Fin.ext hv)
        have hv1 : i.val ≠ 1 := fun hv => h1 (Fin.ext hv)
        have hlt : i.val < 3 := i.isLt
        have hv2 : i.val = 2 := by omega
        exact Fin.ext hv2
      subst h2
      rw [cross_two, s.mul_comm (a 1) (a 0), s.sub_eq_add_neg,
        s.add_neg_cancel]

/-- Scaling the first factor scales the cross product. -/
theorem cross_scale_left (a : R) (x y : V3 R) :
    cross s ((vec3Vops s).scale a x) y
      = (vec3Vops s).scale a (cross s x y) := by
  funext i
  by_cases h0 : i = 0
  · subst h0
    show s.sub (s.mul (s.mul a (x 1)) (y 2)) (s.mul (s.mul a (x 2)) (y 1))
      = s.mul a (s.sub (s.mul (x 1) (y 2)) (s.mul (x 2) (y 1)))
    rw [s.mul_assoc a (x 1) (y 2), s.mul_assoc a (x 2) (y 1),
      ← s.mul_sub a]
  · by_cases h1 : i = 1
    · subst h1
      show s.sub (s.mul (s.mul a (x 2)) (y 0)) (s.mul (s.mul a (x 0)) (y 2))
        = s.mul a (s.sub (s.mul (x 2) (y 0)) (s.mul (x 0) (y 2)))
      rw [s.mul_assoc a (x 2) (y 0), s.mul_assoc a (x 0) (y 2),
        ← s.mul_sub a]
    · have h2 : i = 2 := by
        have hv0 : i.val ≠ 0 := fun hv => h0 (Fin.ext hv)
        have hv1 : i.val ≠ 1 := fun hv => h1 (Fin.ext hv)
        have hlt : i.val < 3 := i.isLt
        have hv2 : i.val = 2 := by omega
        exact Fin.ext hv2
      subst h2
      show s.sub (s.mul (s.mul a (x 0)) (y 1)) (s.mul (s.mul a (x 1)) (y 0))
        = s.mul a (s.sub (s.mul (x 0) (y 1)) (s.mul (x 1) (y 0)))
      rw [s.mul_assoc a (x 0) (y 1), s.mul_assoc a (x 1) (y 0),
        ← s.mul_sub a]

/-- Scaling the second factor scales the cross product. -/
theorem cross_scale_right (a : R) (x y : V3 R) :
    cross s x ((vec3Vops s).scale a y)
      = (vec3Vops s).scale a (cross s x y) := by
  funext i
  by_cases h0 : i = 0
  · subst h0
    show s.sub (s.mul (x 1) (s.mul a (y 2))) (s.mul (x 2) (s.mul a (y 1)))
      = s.mul a (s.sub (s.mul (x 1) (y 2)) (s.mul (x 2) (y 1)))
    rw [s.mul_comm (x 1) (s.mul a (y 2)), s.mul_comm (x 2) (s.mul a (y 1)),
      s.mul_assoc a (y 2) (x 1), s.mul_assoc a (y 1) (x 2),
      s.mul_comm (y 2) (x 1), s.mul_comm (y 1) (x 2),
      ← s.mul_sub a]
  · by_cases h1 : i = 1
    · subst h1
      show s.sub (s.mul (x 2) (s.mul a (y 0))) (s.mul (x 0) (s.mul a (y 2)))
        = s.mul a (s.sub (s.mul (x 2) (y 0)) (s.mul (x 0) (y 2)))
      rw [s.mul_comm (x 2) (s.mul a (y 0)), s.mul_comm (x 0) (s.mul a (y 2)),
        s.mul_assoc a (y 0) (x 2), s.mul_assoc a (y 2) (x 0),
        s.mul_comm (y 0) (x 2), s.mul_comm (y 2) (x 0),
        ← s.mul_sub a]
    · have h2 : i = 2 := by
        have hv0 : i.val ≠ 0 := fun hv => h0 (Fin.ext hv)
        have hv1 : i.val ≠ 1 := fun hv => h1 (Fin.ext hv)
        have hlt : i.val < 3 := i.isLt
        have hv2 : i.val = 2 := by omega
        exact Fin.ext hv2
      subst h2
      show s.sub (s.mul (x 0) (s.mul a (y 1))) (s.mul (x 1) (s.mul a (y 0)))
        = s.mul a (s.sub (s.mul (x 0) (y 1)) (s.mul (x 1) (y 0)))
      rw [s.mul_comm (x 0) (s.mul a (y 1)), s.mul_comm (x 1) (s.mul a (y 0)),
        s.mul_assoc a (y 1) (x 0), s.mul_assoc a (y 0) (x 1),
        s.mul_comm (y 1) (x 0), s.mul_comm (y 0) (x 1),
        ← s.mul_sub a]

end CrossLemmas

section DotLemmas

variable {R : Type u} {s : Scalars R}

/-- The dot product of a vector with itself is nonnegative. -/
theorem dot_self_nonneg (a : V3 R) : s.le s.zero (dot s a a) := by
  show s.le s.zero (s.add (s.add (s.mul (a 0) (a 0)) (s.mul (a 1) (a 1)))
    (s.mul (a 2) (a 2)))
  exact s.le_add_nonneg _ _
    (s.le_add_nonneg _ _ (s.mul_self_nonneg _) (s.mul_self_nonneg _))
    (s.mul_self_nonneg _)

/-- The dot product with the zero vector on the left is zero. -/
theorem dot_zero_left (a : V3 R) : dot s (vec3Vops s).zero a = s.zero := by
  show s.add (s.add (s.mul s.zero (a 0)) (s.mul s.zero (a 1)))
      (s.mul s.zero (a 2)) = s.zero
  rw [s.zero_mul (a 0), s.zero_mul (a 1), s.zero_mul (a 2), s.zero_add,
    s.zero_add]

/-- The dot product with the zero vector on the right is zero. -/
theorem dot_zero_right (a : V3 R) : dot s a (vec3Vops s).zero = s.zero := by
  show s.add (s.add (s.mul (a 0) s.zero) (s.mul (a 1) s.zero))
      (s.mul (a 2) s.zero) = s.zero
  rw [s.mul_zero (a 0), s.mul_zero (a 1), s.mul_zero (a 2), s.zero_add,
    s.zero_add]

/-- The dot product is symmetric. -/
theorem dot_comm (a b : V3 R) : dot s a b = dot s b a := by
  show s.add (s.add (s.mul (a 0) (b 0)) (s.mul (a 1) (b 1)))
        (s.mul (a 2) (b 2))
      = s.add (s.add (s.mul (b 0) (a 0)) (s.mul (b 1) (a 1)))
        (s.mul (b 2) (a 2))
  rw [s.mul_comm (a 0) (b 0), s.mul_comm (a 1) (b 1),
    s.mul_comm (a 2) (b 2)]

/-- Scaling the first factor scales the dot product. -/
theorem dot_scale_left (a : R) (x y : V3 R) :
    dot s ((vec3Vops s).scale a x) y = s.mul a (dot s x y) := by
  show s.add (s.add (s.mul (s.mul a (x 0)) (y 0))
          (s.mul (s.mul a (x 1)) (y 1))) (s.mul (s.mul a (x 2)) (y 2))
      = s.mul a (s.add (s.add (s.mul (x 0) (y 0)) (s.mul (x 1) (y 1)))
          (s.mul (x 2) (y 2)))
  rw [s.mul_assoc a (x 0) (y 0), s.mul_assoc a (x 1) (y 1),
    s.mul_assoc a (x 2) (y 2),
    ← s.add_mul a (s.mul (x 0) (y 0)) (s.mul (x 1) (y 1)),
    ← s.add_mul a (s.add (s.mul (x 0) (y 0)) (s.mul (x 1) (y 1)))
      (s.mul (x 2) (y 2))]

/-- Scaling the second factor scales the dot product. -/
theorem dot_scale_right (a : R) (x y : V3 R) :
    dot s x ((vec3Vops s).scale a y) = s.mul a (dot s x y) := by
  rw [dot_comm, dot_scale_left, dot_comm]

/-- Scaling a vector by zero gives the zero vector. -/
theorem scale_zero_scalar (a : V3 R) :
    (vec3Vops s).scale s.zero a = (vec3Vops s).zero := by
  funext i
  show s.mul s.zero (a i) = s.zero
  exact s.zero_mul _

end DotLemmas

section VecLemmas

variable {R : Type u} {s : Scalars R} (v : Vops R (V3 R) s)

/-- A sum that is zero determines its first term as the negation of the second. -/
theorem vec_eq_neg_of_add_eq_zero (x y : V3 R) (h : v.add x y = v.zero) :
    x = v.neg y := by
  calc x = v.add x v.zero := (v.add_zero x).symm
    _ = v.add x (v.add y (v.neg y)) := by rw [v.add_neg_cancel]
    _ = v.add (v.add x y) (v.neg y) := (v.add_assoc x y (v.neg y)).symm
    _ = v.add v.zero (v.neg y) := by rw [h]
    _ = v.neg y := v.zero_add _

/-- A term equal to a negation makes the sum zero. -/
theorem vec_add_eq_zero_of_eq_neg (x y : V3 R) (h : x = v.neg y) :
    v.add x y = v.zero := by
  calc v.add x y = v.add (v.neg y) y := by rw [h]
    _ = v.zero := v.neg_add_cancel y

/-- A sum with a negated term that is zero determines the first term. -/
theorem vec_eq_of_add_neg_eq_zero (x y : V3 R)
    (h : v.add x (v.neg y) = v.zero) : x = y := by
  calc x = v.add x v.zero := (v.add_zero x).symm
    _ = v.add x (v.add (v.neg y) y) := by rw [v.neg_add_cancel]
    _ = v.add (v.add x (v.neg y)) y := (v.add_assoc x (v.neg y) y).symm
    _ = v.add v.zero y := by rw [h]
    _ = y := v.zero_add _

/-- Equal terms make the sum with a negation zero. -/
theorem vec_add_neg_eq_zero_of_eq (x y : V3 R) (h : x = y) :
    v.add x (v.neg y) = v.zero := by
  rw [h, v.add_neg_cancel]

end VecLemmas

section FluidDefs

variable {R : Type u} {s : Scalars R}

/-- A fluid state at one point: density, velocity, pressure, viscosity.
Density is positive and viscosity is nonnegative. -/
structure FluidState (s : Scalars R) where
  rho : R
  u : V3 R
  p : R
  mu : R
  hrho : s.lt s.zero rho
  hmu : s.le s.zero mu

/-- Abstract derivative values at one point: time derivatives, divergence,
gradients, the Laplacian of velocity, the convective term, the curl, and
the body force. No PDE is assumed here; the values are data. -/
structure FluidDerivs (sys : FluidState s) where
  dtRho : R
  dtU : V3 R
  divU : R
  divRhoU : R
  gradRho : V3 R
  gradP : V3 R
  lapU : V3 R
  conv : V3 R
  curlU : V3 R
  body : V3 R

/-- One half, as the inverse of one plus one. -/
def twoInv : R := s.inv (s.add s.one s.one)

/-- The momentum density, density times velocity. -/
def momentumDensity (sys : FluidState s) : V3 R :=
  (vec3Vops s).scale sys.rho sys.u

/-- The specific kinetic energy, half the squared speed. -/
def specificKineticEnergy (sys : FluidState s) : R :=
  s.mul (twoInv (s := s)) (dot s sys.u sys.u)

/-- The kinetic energy density, density times specific kinetic energy. -/
def kineticEnergyDensity (sys : FluidState s) : R :=
  s.mul sys.rho (specificKineticEnergy sys)

/-- The kinematic viscosity, viscosity over density. -/
def kinematicViscosity (sys : FluidState s) : R := s.div sys.mu sys.rho

/-- The vorticity, the curl of the velocity. -/
def vorticity (sys : FluidState s) (d : FluidDerivs sys) : V3 R := d.curlU

/-- The enstrophy, the squared size of the vorticity. -/
def enstrophy (sys : FluidState s) (d : FluidDerivs sys) : R :=
  dot s d.curlU d.curlU

/-- The viscous dissipation rate, viscosity times enstrophy. -/
def dissipation (sys : FluidState s) (d : FluidDerivs sys) : R :=
  s.mul sys.mu (enstrophy sys d)

/-- The Bernoulli function, specific kinetic energy plus pressure over
density plus a potential. -/
def bernoulliFn (sys : FluidState s) (phi : R) : R :=
  s.add (s.add (specificKineticEnergy sys) (s.div sys.p sys.rho)) phi

/-- The Euler residual: time derivative of velocity, plus the convective
term, plus the pressure gradient over density. -/
def eulerResidual (sys : FluidState s) (d : FluidDerivs sys) : V3 R :=
  (vec3Vops s).add ((vec3Vops s).add d.dtU d.conv)
    ((vec3Vops s).scale (s.inv sys.rho) d.gradP)

/-- The viscous force, kinematic viscosity times the Laplacian of velocity. -/
def viscousForce (sys : FluidState s) (d : FluidDerivs sys) : V3 R :=
  (vec3Vops s).scale (kinematicViscosity sys) d.lapU

/-- The Navier-Stokes residual: the Euler residual minus the viscous force. -/
def navierStokesResidual (sys : FluidState s) (d : FluidDerivs sys) : V3 R :=
  (vec3Vops s).add (eulerResidual sys d)
    ((vec3Vops s).neg (viscousForce sys d))

/-- The continuity equation: the time derivative of density plus the
divergence of the momentum density is zero. -/
def continuityEq (sys : FluidState s) (d : FluidDerivs sys) : Prop :=
  s.add d.dtRho d.divRhoU = s.zero

/-- The Euler equation: the Euler residual is zero. -/
def eulerEq (sys : FluidState s) (d : FluidDerivs sys) : Prop :=
  eulerResidual sys d = (vec3Vops s).zero

/-- The Navier-Stokes equation: the Navier-Stokes residual is zero. -/
def navierStokesEq (sys : FluidState s) (d : FluidDerivs sys) : Prop :=
  navierStokesResidual sys d = (vec3Vops s).zero

end FluidDefs

section FluidThms

variable {R : Type u} {s : Scalars R}

/-- Density is positive. -/
theorem rho_pos (sys : FluidState s) : s.lt s.zero sys.rho := sys.hrho

/-- Density is nonzero. -/
theorem rho_ne_zero (sys : FluidState s) : sys.rho ≠ s.zero :=
  Ne.symm (s.lt_ne _ _ (rho_pos sys))

/-- Density is nonnegative. -/
theorem rho_nonneg (sys : FluidState s) : s.le s.zero sys.rho :=
  s.lt_le _ _ (rho_pos sys)

/-- One half is positive. -/
theorem twoInv_pos : s.lt s.zero (twoInv (s := s)) :=
  s.inv_pos _ two_pos

/-- One half is nonnegative. -/
theorem twoInv_nonneg : s.le s.zero (twoInv (s := s)) :=
  s.lt_le _ _ twoInv_pos

/-- The dot product of momentum density with velocity is density times
the squared speed. -/
theorem momentum_density_dot (sys : FluidState s) :
    dot s (momentumDensity sys) sys.u
      = s.mul sys.rho (dot s sys.u sys.u) :=
  dot_scale_left sys.rho sys.u sys.u

/-- The specific kinetic energy is nonnegative. -/
theorem specific_kinetic_nonneg (sys : FluidState s) :
    s.le s.zero (specificKineticEnergy sys) :=
  s.mul_nonneg _ _ twoInv_nonneg (dot_self_nonneg sys.u)

/-- The kinetic energy density is nonnegative. -/
theorem kinetic_energy_nonneg (sys : FluidState s) :
    s.le s.zero (kineticEnergyDensity sys) :=
  s.mul_nonneg _ _ (rho_nonneg sys) (specific_kinetic_nonneg sys)

/-- At rest, the specific kinetic energy is zero. -/
theorem specific_kinetic_zero_of_rest (sys : FluidState s)
    (hu : sys.u = (vec3Vops s).zero) :
    specificKineticEnergy sys = s.zero := by
  show s.mul (twoInv (s := s)) (dot s sys.u sys.u) = s.zero
  rw [hu, dot_zero_left, s.mul_zero]

/-- At rest, the kinetic energy density is zero. -/
theorem kinetic_energy_zero_of_rest (sys : FluidState s)
    (hu : sys.u = (vec3Vops s).zero) :
    kineticEnergyDensity sys = s.zero := by
  show s.mul sys.rho (specificKineticEnergy sys) = s.zero
  rw [specific_kinetic_zero_of_rest sys hu, s.mul_zero]

/-- The kinematic viscosity is nonnegative. -/
theorem kinematic_viscosity_nonneg (sys : FluidState s) :
    s.le s.zero (kinematicViscosity sys) := by
  show s.le s.zero (s.div sys.mu sys.rho)
  rw [s.div_eq_mul_inv]
  exact s.mul_nonneg _ _ sys.hmu
    (s.inv_nonneg _ (s.lt_le _ _ (rho_pos sys)))

/-- With zero viscosity, the kinematic viscosity is zero. -/
theorem kinematic_viscosity_zero_of_mu_zero (sys : FluidState s)
    (hmu : sys.mu = s.zero) : kinematicViscosity sys = s.zero := by
  show s.div sys.mu sys.rho = s.zero
  rw [hmu, s.div_eq_mul_inv, s.zero_mul]

/-- The continuity equation, expanded by the product rule for the
divergence of the momentum density. -/
theorem continuity_expanded (sys : FluidState s) (d : FluidDerivs sys)
    (hprod : d.divRhoU
      = s.add (s.mul sys.rho d.divU) (dot s sys.u d.gradRho))
    (hc : s.add d.dtRho d.divRhoU = s.zero) :
    d.dtRho
      = s.neg (s.add (s.mul sys.rho d.divU) (dot s sys.u d.gradRho)) := by
  have h1 : d.dtRho = s.neg d.divRhoU := by
    calc d.dtRho = s.add d.dtRho s.zero := (s.add_zero _).symm
      _ = s.add d.dtRho (s.add d.divRhoU (s.neg d.divRhoU)) := by
          rw [s.add_neg_cancel]
      _ = s.add (s.add d.dtRho d.divRhoU) (s.neg d.divRhoU) :=
          (s.add_assoc _ _ _).symm
      _ = s.add s.zero (s.neg d.divRhoU) := by rw [hc]
      _ = s.neg d.divRhoU := s.zero_add _
  rw [h1, hprod]

/-- The continuity equation, stated through `continuityEq`, expands by
the product rule for the divergence of the momentum density. -/
theorem continuityEq_expanded (sys : FluidState s) (d : FluidDerivs sys)
    (hprod : d.divRhoU
      = s.add (s.mul sys.rho d.divU) (dot s sys.u d.gradRho))
    (hc : continuityEq sys d) :
    d.dtRho
      = s.neg (s.add (s.mul sys.rho d.divU) (dot s sys.u d.gradRho)) :=
  continuity_expanded sys d hprod hc

/-- With divergence-free velocity, continuity says the density changes
only through the density gradient along the flow. -/
theorem continuity_incompressible (sys : FluidState s) (d : FluidDerivs sys)
    (hprod : d.divRhoU
      = s.add (s.mul sys.rho d.divU) (dot s sys.u d.gradRho))
    (hc : s.add d.dtRho d.divRhoU = s.zero)
    (hdiv : d.divU = s.zero) :
    d.dtRho = s.neg (dot s sys.u d.gradRho) := by
  have hexp := continuity_expanded sys d hprod hc
  rw [hdiv, s.mul_zero, s.zero_add] at hexp
  exact hexp

/-- With constant density in time and no density gradient, the velocity
is divergence-free. -/
theorem incompressible_div_free (sys : FluidState s) (d : FluidDerivs sys)
    (hprod : d.divRhoU
      = s.add (s.mul sys.rho d.divU) (dot s sys.u d.gradRho))
    (hc : s.add d.dtRho d.divRhoU = s.zero)
    (hdt : d.dtRho = s.zero)
    (hgrad : d.gradRho = (vec3Vops s).zero) : d.divU = s.zero := by
  have hexp := continuity_expanded sys d hprod hc
  rw [hdt, hgrad, dot_zero_right, s.add_zero] at hexp
  have hmul : s.mul sys.rho d.divU = s.zero := neg_eq_zero _ hexp.symm
  rcases s.mul_eq_zero _ _ hmul with h | h
  · exact absurd h (rho_ne_zero sys)
  · exact h

/-- The Euler equation says the time derivative of velocity is minus the
convective term plus the pressure term. -/
theorem euler_dtU (sys : FluidState s) (d : FluidDerivs sys)
    (h : eulerEq sys d) :
    d.dtU = (vec3Vops s).neg ((vec3Vops s).add d.conv
      ((vec3Vops s).scale (s.inv sys.rho) d.gradP)) := by
  have h2 : (vec3Vops s).add d.dtU ((vec3Vops s).add d.conv
        ((vec3Vops s).scale (s.inv sys.rho) d.gradP))
      = (vec3Vops s).zero := by
    rw [← (vec3Vops s).add_assoc]
    exact h
  exact vec_eq_neg_of_add_eq_zero (vec3Vops s) d.dtU _ h2

/-- The Euler equation holds exactly when the time derivative of velocity
takes the stated form. -/
theorem euler_eq_iff_dtU (sys : FluidState s) (d : FluidDerivs sys) :
    eulerEq sys d ↔ d.dtU = (vec3Vops s).neg ((vec3Vops s).add d.conv
      ((vec3Vops s).scale (s.inv sys.rho) d.gradP)) := by
  constructor
  · exact euler_dtU sys d
  · intro h
    have h2 : (vec3Vops s).add d.dtU ((vec3Vops s).add d.conv
          ((vec3Vops s).scale (s.inv sys.rho) d.gradP))
        = (vec3Vops s).zero :=
      vec_add_eq_zero_of_eq_neg (vec3Vops s) d.dtU _ h
    show eulerResidual sys d = (vec3Vops s).zero
    show (vec3Vops s).add ((vec3Vops s).add d.dtU d.conv)
        ((vec3Vops s).scale (s.inv sys.rho) d.gradP)
      = (vec3Vops s).zero
    rw [(vec3Vops s).add_assoc]
    exact h2

/-- With no pressure gradient, the Euler equation is the convective
equation alone. -/
theorem euler_no_pressure (sys : FluidState s) (d : FluidDerivs sys)
    (hgrad : d.gradP = (vec3Vops s).zero) :
    eulerEq sys d ↔ (vec3Vops s).add d.dtU d.conv = (vec3Vops s).zero := by
  have hres : eulerResidual sys d = (vec3Vops s).add d.dtU d.conv := by
    show (vec3Vops s).add ((vec3Vops s).add d.dtU d.conv)
        ((vec3Vops s).scale (s.inv sys.rho) d.gradP)
      = (vec3Vops s).add d.dtU d.conv
    rw [hgrad, (vec3Vops s).scale_zero, (vec3Vops s).add_zero]
  show eulerResidual sys d = (vec3Vops s).zero ↔ _
  rw [hres]

/-- The Navier-Stokes equation holds exactly when the Euler residual
equals the viscous force. -/
theorem navier_stokes_eq_iff (sys : FluidState s) (d : FluidDerivs sys) :
    navierStokesEq sys d ↔ eulerResidual sys d = viscousForce sys d := by
  constructor
  · intro h
    show eulerResidual sys d = viscousForce sys d
    exact vec_eq_of_add_neg_eq_zero (vec3Vops s) (eulerResidual sys d)
      (viscousForce sys d) h
  · intro h
    show navierStokesResidual sys d = (vec3Vops s).zero
    show (vec3Vops s).add (eulerResidual sys d)
        ((vec3Vops s).neg (viscousForce sys d)) = (vec3Vops s).zero
    exact vec_add_neg_eq_zero_of_eq (vec3Vops s) (eulerResidual sys d)
      (viscousForce sys d) h

/-- With zero viscosity, Navier-Stokes is Euler. -/
theorem navier_stokes_of_euler_no_viscosity (sys : FluidState s)
    (d : FluidDerivs sys) (hmu : sys.mu = s.zero) :
    navierStokesEq sys d ↔ eulerEq sys d := by
  have hvisc : viscousForce sys d = (vec3Vops s).zero := by
    show (vec3Vops s).scale (kinematicViscosity sys) d.lapU
      = (vec3Vops s).zero
    rw [kinematic_viscosity_zero_of_mu_zero sys hmu, scale_zero_scalar]
  show navierStokesResidual sys d = (vec3Vops s).zero ↔
    eulerResidual sys d = (vec3Vops s).zero
  show (vec3Vops s).add (eulerResidual sys d)
      ((vec3Vops s).neg (viscousForce sys d)) = (vec3Vops s).zero ↔ _
  rw [hvisc, (vec3Vops s).neg_zero, (vec3Vops s).add_zero]

/-- With a harmonic velocity field, Navier-Stokes is Euler. -/
theorem navier_stokes_of_euler_no_laplacian (sys : FluidState s)
    (d : FluidDerivs sys) (hlap : d.lapU = (vec3Vops s).zero) :
    navierStokesEq sys d ↔ eulerEq sys d := by
  have hvisc : viscousForce sys d = (vec3Vops s).zero := by
    show (vec3Vops s).scale (kinematicViscosity sys) d.lapU
      = (vec3Vops s).zero
    rw [hlap, (vec3Vops s).scale_zero]
  show navierStokesResidual sys d = (vec3Vops s).zero ↔
    eulerResidual sys d = (vec3Vops s).zero
  show (vec3Vops s).add (eulerResidual sys d)
      ((vec3Vops s).neg (viscousForce sys d)) = (vec3Vops s).zero ↔ _
  rw [hvisc, (vec3Vops s).neg_zero, (vec3Vops s).add_zero]

/-- Enstrophy is nonnegative. -/
theorem enstrophy_nonneg (sys : FluidState s) (d : FluidDerivs sys) :
    s.le s.zero (enstrophy sys d) :=
  dot_self_nonneg d.curlU

/-- The cross product is orthogonal to its first factor. -/
theorem vorticity_cross_orthogonal (a b : V3 R) :
    dot s (cross s a b) a = s.zero :=
  dot_cross_self_left a b

/-- A curl that equals a self cross product is zero. -/
theorem vorticity_zero_of_self_cross (sys : FluidState s)
    (d : FluidDerivs sys)
    (h : d.curlU = cross s sys.u sys.u) :
    vorticity sys d = (vec3Vops s).zero := by
  show d.curlU = (vec3Vops s).zero
  rw [h, cross_self]

/-- The viscous dissipation rate is nonnegative. -/
theorem dissipation_nonneg (sys : FluidState s) (d : FluidDerivs sys) :
    s.le s.zero (dissipation sys d) :=
  s.mul_nonneg _ _ sys.hmu (enstrophy_nonneg sys d)

/-- An energy balance rearranges: the rate plus dissipation equals work. -/
theorem energy_balance_add (a b c : R)
    (h : a = s.sub b c) : s.add a c = b := by
  rw [h, s.sub_eq_add_neg]
  calc s.add (s.add b (s.neg c)) c
      = s.add b (s.add (s.neg c) c) := s.add_assoc _ _ _
    _ = s.add b s.zero := by rw [s.neg_add_cancel]
    _ = b := s.add_zero _

/-- The Bernoulli function splits into kinetic energy plus the rest. -/
theorem bernoulli_split (sys : FluidState s) (phi : R) :
    bernoulliFn sys phi
      = s.add (specificKineticEnergy sys)
          (s.add (s.div sys.p sys.rho) phi) := by
  show s.add (s.add (specificKineticEnergy sys) (s.div sys.p sys.rho)) phi
      = s.add (specificKineticEnergy sys)
          (s.add (s.div sys.p sys.rho) phi)
  exact s.add_assoc _ _ _

/-- At rest with no pressure, the Bernoulli function is the potential. -/
theorem bernoulli_at_rest (sys : FluidState s) (phi : R)
    (hu : sys.u = (vec3Vops s).zero) (hp : sys.p = s.zero) :
    bernoulliFn sys phi = phi := by
  show s.add (s.add (specificKineticEnergy sys) (s.div sys.p sys.rho)) phi
      = phi
  rw [specific_kinetic_zero_of_rest sys hu, hp, s.div_eq_mul_inv,
    s.zero_mul, s.zero_add, s.zero_add]

end FluidThms

/-- Compiled example: kinetic energy is nonnegative. -/
example {R : Type u} {s : Scalars R} (sys : FluidState s) :
    s.le s.zero (kineticEnergyDensity sys) :=
  kinetic_energy_nonneg sys

/-- Compiled example: with zero viscosity, Navier-Stokes is Euler. -/
example {R : Type u} {s : Scalars R} (sys : FluidState s)
    (d : FluidDerivs sys) (hmu : sys.mu = s.zero) :
    navierStokesEq sys d ↔ eulerEq sys d :=
  navier_stokes_of_euler_no_viscosity sys d hmu

/-- Compiled example: enstrophy is nonnegative. -/
example {R : Type u} {s : Scalars R} (sys : FluidState s)
    (d : FluidDerivs sys) : s.le s.zero (enstrophy sys d) :=
  enstrophy_nonneg sys d

#print axioms rho_pos
#print axioms rho_ne_zero
#print axioms rho_nonneg
#print axioms twoInv_pos
#print axioms twoInv_nonneg
#print axioms momentum_density_dot
#print axioms specific_kinetic_nonneg
#print axioms kinetic_energy_nonneg
#print axioms specific_kinetic_zero_of_rest
#print axioms kinetic_energy_zero_of_rest
#print axioms kinematic_viscosity_nonneg
#print axioms kinematic_viscosity_zero_of_mu_zero
#print axioms continuity_expanded
#print axioms continuityEq_expanded
#print axioms continuity_incompressible
#print axioms incompressible_div_free
#print axioms euler_dtU
#print axioms euler_eq_iff_dtU
#print axioms euler_no_pressure
#print axioms navier_stokes_eq_iff
#print axioms navier_stokes_of_euler_no_viscosity
#print axioms navier_stokes_of_euler_no_laplacian
#print axioms enstrophy_nonneg
#print axioms vorticity_cross_orthogonal
#print axioms vorticity_zero_of_self_cross
#print axioms dissipation_nonneg
#print axioms energy_balance_add
#print axioms bernoulli_split
#print axioms bernoulli_at_rest
#print axioms dot_self_nonneg
#print axioms dot_zero_left
#print axioms dot_zero_right
#print axioms dot_comm
#print axioms dot_scale_left
#print axioms dot_scale_right
#print axioms scale_zero_scalar
#print axioms vec_eq_neg_of_add_eq_zero
#print axioms vec_add_eq_zero_of_eq_neg
#print axioms vec_eq_of_add_neg_eq_zero
#print axioms vec_add_neg_eq_zero_of_eq
#print axioms dot_cross_self_left
#print axioms dot_cross_self_right
#print axioms cross_antisymm
#print axioms cross_self
#print axioms cross_scale_left
#print axioms cross_scale_right
#print axioms mul_perm
#print axioms neg_telescope
#print axioms log_mul_eq

end LeanFluids
