/-
Copyright (c) 2026 Pedro Sánchez Terraf. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Pedro Sánchez Terraf
-/
import Mathlib.Logic.Basic
import Mathlib.Tactic.Linarith

/-!
# Deducción natural

Primeros pasos con las reglas de introducción y eliminación de la
lógica proposicional, usando tácticas de Lean:

* `→`: `intro` (introducción), `apply`/`exact` (eliminación, *modus ponens*).
* `∧`: `constructor` (introducción), `.left`/`.right` u `obtain` (eliminación).
* `∨`: `left`/`right` (introducción), `rcases`/`obtain` (eliminación por casos).
* `¬p`: es `p → False`; `False.elim` / `absurd` dan el *ex falso*.
-/

namespace DeduccionNatural

variable (p q r : Prop)

/-- *Modus ponens*: `p → q` es espacio de funciones. -/
theorem modusPonens (hpq : p → q) (hp : p) : q := by
  sorry

/-- La conjunción corresponde a pares. -/
theorem and_conmuta : p ∧ q → q ∧ p := by
  sorry

/--
Conmutatividad de la disyunción, por eliminación por casos `left` y `right`,
subgoles
-/
theorem or_conmuta : p ∨ q → q ∨ p := by
  sorry

/--
Trabajo con hipótesis, cuantificadores (`have`, `rcases`, `existsi`)
-/
example (f : A → A) (h : ∀ y : A, ∃ x : A, f (f x) = y) (a : A) : ∃ b : A, f b = a := by
  have ha : ∃ x : A, f (f x) = a := h a
  rcases ha with ⟨b, hb⟩
  existsi f b
  exact hb

end DeduccionNatural
