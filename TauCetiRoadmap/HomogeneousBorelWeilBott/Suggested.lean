module

public import Mathlib
public import TauCeti.Algebra.Coalgebra.Comodule.Abelian
public import TauCeti.Algebra.Coalgebra.Comodule.EnoughInjectives
public import TauCeti.Algebra.Coalgebra.Comodule.Induced.Adjunction
public import TauCeti.Algebra.Coalgebra.Comodule.Induced.Identity
public import TauCeti.Algebra.Coalgebra.Comodule.Induced.Transitivity
public import TauCeti.Algebra.Homology.ModuleCat.FlatQuotient
public import TauCeti.AlgebraicGeometry.Cohomology.HigherDirectImage.FlatBaseChange
public import TauCeti.AlgebraicGeometry.Cohomology.HigherDirectImage.ProjectionFormula
public import TauCeti.AlgebraicGeometry.Cohomology.HigherDirectImage.Quasicoherent
public import TauCeti.AlgebraicGeometry.Descent.QuasicoherentSheaf.Separated
public import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Section
public import TauCeti.AlgebraicGeometry.NormalCone.Pullback
public import TauCeti.CategoryTheory.Abelian.RightDerived
public import TauCeti.Data.Nat.Choose.Digits
public import TauCeti.LinearAlgebra.RootSystem.Inversions.DominantChamber
public import TauCeti.LinearAlgebra.RootSystem.Inversions.Length
public import TauCeti.LinearAlgebra.RootSystem.Weyl.Vector
public import TauCeti.RingTheory.Flat.Extensions

/-!
# The Borel–Weil–Bott theorem: Layer 0

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here suggest Lean forms for particular milestones. Discharging them finishes neither
the layer nor the roadmap. Proofs of the longer targets are left as `sorry`. Short ones are given.

* §§0.1–0.2 are about higher direct images on a flat cover and along a composite of morphisms.
* §§0.3–0.5 give the pairing on direct images, the Künneth map and the diagonal of a relative curve.
  The sheaf of differentials of `p` appears as the conormal sheaf of its diagonal, because
  `AlgebraicGeometry.Scheme.relativeDifferentials` has an affine base.
* §0.6 is base change for bounded complexes of flat modules.
* §0.9 defines `R^i ind` for comodules over flat coalgebras.
* §§0.11–0.12 are about shifted weights and the binary copairing.

Linearized modules (§0.7), the quotient `𝒫/H` of a torsor (§0.8) and parabolic subgroups over `ℤ`
(§0.10) are not prototyped here.
-/

public section

namespace TauCetiRoadmap.HomogeneousBorelWeilBott

open CategoryTheory
open scoped TensorProduct

universe u v w

set_option linter.unusedSectionVars false

/-! ## Direct images (§§0.1–0.5) -/

section FlatCover

open AlgebraicGeometry TauCeti.AlgebraicGeometry MonoidalCategory

variable {X Y : Scheme.{u}} (p : X ⟶ Y) (M : X.Modules) (q : ℕ)

/-- The formation of `R^q p_* M` commutes with every base change `Y' ⟶ Y` (§0.1). -/
def CommutesWithBaseChange : Prop :=
  ∀ ⦃Y' : Scheme.{u}⦄ (g : Y' ⟶ Y),
    IsIso ((higherDirectImageBaseChange (Limits.pullback.condition (f := p) (g := g)) q).app M)

variable [QuasiCompact p] [QuasiSeparated p] [M.IsQuasicoherent]
  {ι : Type v} {Y' : ι → Scheme.{u}} (c : ∀ i, Y' i ⟶ Y) [∀ i, Flat (c i)]
  (hc : Sieve.ofArrows Y' c ∈ Scheme.fpqcTopology Y)

include hc

/-- A higher direct image vanishes if and only if it vanishes on a flat cover (§0.1). -/
theorem isZero_higherDirectImage_iff_of_fpqc :
    Limits.IsZero ((p.higherDirectImage q).obj M) ↔
      ∀ i, Limits.IsZero (((Limits.pullback.snd p (c i)).higherDirectImage q).obj
        ((Scheme.Modules.pullback (Limits.pullback.fst p (c i))).obj M)) := by
  have hiso (i : ι) :=
    (IsPullback.of_hasPullback p (c i)).isIso_higherDirectImageBaseChange_app q M
  constructor
  · intro h i
    have := hiso i
    exact ((Scheme.Modules.pullback (c i)).map_isZero h).of_iso
      (asIso ((higherDirectImageBaseChange (IsPullback.of_hasPullback p (c i)).w q).app M)).symm
  · intro h
    have := Scheme.Hom.isQuasicoherent_higherDirectImage p M q
    rw [Limits.IsZero.iff_id_eq_zero]
    refine Scheme.Modules.Hom.ext_of_fpqc _ _ c hc fun i ↦ ?_
    have := hiso i
    exact ((h i).of_iso (asIso ((higherDirectImageBaseChange
      (IsPullback.of_hasPullback p (c i)).w q).app M))).eq_of_src _ _

/-- Finite local freeness of a higher direct image can be checked on a flat cover (§0.1). -/
theorem isFiniteLocallyFree_higherDirectImage_iff_of_fpqc :
    Scheme.Modules.isFiniteLocallyFree Y ((p.higherDirectImage q).obj M) ↔
      ∀ i, Scheme.Modules.isFiniteLocallyFree (Y' i)
        (((Limits.pullback.snd p (c i)).higherDirectImage q).obj
          ((Scheme.Modules.pullback (Limits.pullback.fst p (c i))).obj M)) := by
  sorry

/-- If on every member of a flat cover the formation of `R^q p_* M` commutes with every base change,
then it does so on `Y` (§0.1). The base changes `Y'' ⟶ Y` are not assumed flat. -/
theorem commutesWithBaseChange_of_fpqc
    (h : ∀ i, CommutesWithBaseChange (Limits.pullback.snd p (c i))
      ((Scheme.Modules.pullback (Limits.pullback.fst p (c i))).obj M) q) :
    CommutesWithBaseChange p M q := by
  sorry

end FlatCover

section OneRow

variable {A B C : Type*} [Category* A] [Category* B] [Category* C]
  [Abelian A] [Abelian B] [Abelian C]
  [HasInjectiveResolutions A] [HasInjectiveResolutions B]

/-- If only one right derived functor `R^a F` is nonzero on `M`, then `R^{n+a}(G ∘ F)` is
`R^n G (R^a F)` on `M`, and the lower derived functors of the composite vanish (§0.2). The
roadmap also asks for naturality in `M`, which `Nonempty` does not record. -/
theorem rightDerived_comp_of_one_row (F : A ⥤ B) (G : B ⥤ C) [F.Additive] [G.Additive]
    [Limits.PreservesFiniteLimits F] [Limits.PreservesFiniteLimits G]
    (hF : ∀ I : A, Injective I → ∀ q, Limits.IsZero ((G.rightDerived (q + 1)).obj (F.obj I)))
    (a : ℕ) (M : A) (hM : ∀ q, q ≠ a → Limits.IsZero ((F.rightDerived q).obj M)) :
    (∀ n, Nonempty (((F ⋙ G).rightDerived (n + a)).obj M ≅
      (G.rightDerived n).obj ((F.rightDerived a).obj M))) ∧
    ∀ n < a, Limits.IsZero (((F ⋙ G).rightDerived n).obj M) := by
  sorry

end OneRow

section SchemeOneRow

open AlgebraicGeometry TauCeti.AlgebraicGeometry

/-- One nonzero row for direct images (§0.2). There is no flatness, finiteness or quasi-coherence
hypothesis, because the direct image of an injective module is flasque. -/
theorem higherDirectImage_comp_of_one_row {X Y S : Scheme.{u}} (p : X ⟶ Y) (g : Y ⟶ S)
    (M : X.Modules) (a : ℕ) (hM : ∀ q, q ≠ a → Limits.IsZero ((p.higherDirectImage q).obj M)) :
    (∀ n, Nonempty (((p ≫ g).higherDirectImage (n + a)).obj M ≅
      (g.higherDirectImage n).obj ((p.higherDirectImage a).obj M))) ∧
    ∀ n < a, Limits.IsZero (((p ≫ g).higherDirectImage n).obj M) := by
  sorry

end SchemeOneRow

section Pairing

open AlgebraicGeometry TauCeti.AlgebraicGeometry MonoidalCategory

variable {X Y : Scheme.{u}} (f : X ⟶ Y)

/-- The pairing `E ⊗ R^q f_* N ⟶ R^q f_* P` of a map `E ⟶ f_* L` and a pairing `L ⊗ N ⟶ P`, for `E`
finite locally free (§0.3). For `f_* L` finite locally free take `E = f_* L`. It is built from the
projection formula. The roadmap constructs it for every module in place of `E`. -/
noncomputable def higherDirectImagePairing (E : FiniteLocallyFreeSheaf Y) {L N P : X.Modules}
    (e : E.obj ⟶ (Scheme.Modules.pushforward f).obj L) (μ : L ⊗ N ⟶ P) (q : ℕ) :
    E.obj ⊗ (f.higherDirectImage q).obj N ⟶ (f.higherDirectImage q).obj P :=
  (FiniteLocallyFreeSheaf.higherDirectImageTensorLeftIso f E q).hom.app N ≫
    (f.higherDirectImage q).map
      ((eqToHom (FiniteLocallyFreeSheaf.pullback_obj_obj f E) ≫
        ((Scheme.Modules.pullbackPushforwardAdjunction f).homEquiv _ _).symm e) ▷ N ≫ μ)

/-- Naturality of the pairing in `N ⟶ N'` and `P ⟶ P'` (§0.3). -/
theorem higherDirectImagePairing_naturality (E : FiniteLocallyFreeSheaf Y) {L N P N' P' : X.Modules}
    (e : E.obj ⟶ (Scheme.Modules.pushforward f).obj L) (μ : L ⊗ N ⟶ P) (μ' : L ⊗ N' ⟶ P')
    (α : N ⟶ N') (β : P ⟶ P') (h : μ ≫ β = L ◁ α ≫ μ') (q : ℕ) :
    higherDirectImagePairing f E e μ q ≫ (f.higherDirectImage q).map β =
      E.obj ◁ (f.higherDirectImage q).map α ≫ higherDirectImagePairing f E e μ' q := by
  have hn : E.obj ◁ (f.higherDirectImage q).map α ≫
      (FiniteLocallyFreeSheaf.higherDirectImageTensorLeftIso f E q).hom.app N' =
      (FiniteLocallyFreeSheaf.higherDirectImageTensorLeftIso f E q).hom.app N ≫
        (f.higherDirectImage q).map (((FiniteLocallyFreeSheaf.pullback f).obj E).obj ◁ α) :=
    (FiniteLocallyFreeSheaf.higherDirectImageTensorLeftIso f E q).hom.naturality α
  rw [higherDirectImagePairing, higherDirectImagePairing, Category.assoc, ← Functor.map_comp,
    Category.assoc, h, ← Category.assoc (E.obj ◁ _), hn, Category.assoc, ← Functor.map_comp,
    whisker_exchange_assoc]

variable {Z W : Scheme.{u}} {p : X ⟶ Y} {q : Z ⟶ Y} {a : W ⟶ X} {b : W ⟶ Z}

/-- Multiplication of sections `p_* L ⊗ q_* K ⟶ r_* (L ⊠ K)` on a commutative square with diagonal
`r = a ≫ p` (§0.4). -/
noncomputable def pushforwardTensorHom (h : a ≫ p = b ≫ q) (L : X.Modules) (K : Z.Modules) :
    (Scheme.Modules.pushforward p).obj L ⊗ (Scheme.Modules.pushforward q).obj K ⟶
      (Scheme.Modules.pushforward (a ≫ p)).obj
        ((Scheme.Modules.pullback a).obj L ⊗ (Scheme.Modules.pullback b).obj K) :=
  ((Scheme.Modules.pushforward p).map
      ((Scheme.Modules.pullbackPushforwardAdjunction a).unit.app L) ≫
      (Scheme.Modules.pushforwardComp a p).hom.app _ ⊗ₘ
    (Scheme.Modules.pushforward q).map
      ((Scheme.Modules.pullbackPushforwardAdjunction b).unit.app K) ≫
      (Scheme.Modules.pushforwardComp b q).hom.app _ ≫
      (Scheme.Modules.pushforwardCongr h.symm).hom.app _) ≫
    Functor.LaxMonoidal.μ (Scheme.Modules.pushforward (a ≫ p)) _ _

/-- The Künneth formula in degree zero (§0.4). -/
theorem isIso_pushforwardTensorHom (h : IsPullback a b p q) [QuasiCompact p] [QuasiSeparated p]
    [Flat q] (L : X.Modules) [L.IsQuasicoherent]
    (hL : Scheme.Modules.isFiniteLocallyFree Y ((Scheme.Modules.pushforward p).obj L))
    (K : FiniteLocallyFreeSheaf Z) : IsIso (pushforwardTensorHom h.w L K.obj) := by
  sorry

end Pairing

section Diagonal

open AlgebraicGeometry TauCeti.AlgebraicGeometry MonoidalCategory

variable {X Y : Scheme.{u}} (p : X ⟶ Y) [IsSeparated p] [SmoothOfRelativeDimension 1 p]

/-- The diagonal of a separated smooth relative curve is a relative effective Cartier divisor for
the second projection (§0.5). -/
theorem isRelativeEffectiveCartier_ker_diagonal :
    (Limits.pullback.diagonal p).ker.IsRelativeEffectiveCartier (Limits.pullback.snd p p) :=
  Scheme.Hom.isRelativeEffectiveCartier_ker_of_smoothOfRelativeDimension _
    (Limits.pullback.diagonal_snd p)

/-- A section `s` of `p` is the pullback of the diagonal along `x ↦ (x, s (p x))` (§0.5). -/
theorem isPullback_section_diagonal {p : X ⟶ Y} (s : Y ⟶ X) (hs : s ≫ p = 𝟙 Y) :
    IsPullback s s (Limits.pullback.lift (𝟙 X) (p ≫ s) (by simp [hs]))
      (Limits.pullback.diagonal p) := by
  refine IsPullback.of_isLimit' ⟨by apply Limits.pullback.hom_ext <;> simp [reassoc_of% hs]⟩
    (Limits.PullbackCone.IsLimit.mk _ (fun c ↦ c.fst ≫ p) (fun c ↦ ?_) (fun c ↦ ?_)
      fun c m h₁ _ ↦ by rw [← h₁, Category.assoc, hs, Category.comp_id])
  all_goals
    have h₁ : c.fst = c.snd := by
      simpa using c.condition =≫ Limits.pullback.fst p p
    have h₂ : c.fst ≫ p ≫ s = c.snd := by
      simpa using c.condition =≫ Limits.pullback.snd p p
  · rw [Category.assoc, h₂, h₁]
  · rw [Category.assoc, h₂]

/-- The conormal algebra of a section is the pullback of that of the diagonal (§0.5). In degree one
this is `s^* Ω_p ≅ s^* 𝒪(-s)`, with `Ω_p` in the form of the conormal sheaf of the diagonal. -/
theorem isIso_normalConeAlgebraPullbackHom_section (s : Y ⟶ X) [IsImmersion s]
    (hs : s ≫ p = 𝟙 Y) :
    IsIso (Scheme.Hom.normalConeAlgebraPullbackHom (isPullback_section_diagonal s hs)) := by
  sorry

/-- The residue sequence `0 ⟶ Ω_p ⟶ Ω_p(s) ⟶ s_* 𝒪_Y ⟶ 0` of a section (§0.5). The term `Ω_p(s)` is
specified by `Ω_p(s) ⊗ 𝒪(-s) ≅ Ω_p`. The roadmap fixes the maps, which this form does not. -/
theorem exists_residue_sequence (s : Y ⟶ X) (hs : s ≫ p = 𝟙 Y) :
    ∃ S : ShortComplex X.Modules, S.ShortExact ∧
      Nonempty (S.X₁ ≅ (Limits.pullback.diagonal p).conormal.obj) ∧
      Nonempty (S.X₂ ⊗ s.ker.sheaf ≅ (Limits.pullback.diagonal p).conormal.obj) ∧
      Nonempty (S.X₃ ≅ (Scheme.Modules.pushforward s).obj (𝟙_ _)) := by
  sorry

end Diagonal

/-! ## Complexes of flat modules (§0.6) -/

section FlatComplexes

variable {R : Type u} [CommRing R]

/-- An extension of flat modules is flat. -/
theorem flat_of_exact {L M N : Type*} [AddCommGroup L] [Module R L] [AddCommGroup M] [Module R M]
    [AddCommGroup N] [Module R N] [Module.Flat R L] [Module.Flat R N] (f : L →ₗ[R] M)
    (g : M →ₗ[R] N) (hf : Function.Injective f) (hfg : Function.Exact f g)
    (hg : Function.Surjective g) : Module.Flat R M := by
  rw [Module.Flat.iff_rTensor_preserves_injective_linearMap]
  intro A B _ _ _ _ i hi
  rw [injective_iff_map_eq_zero]
  intro x hx
  have h₁ : g.lTensor A x = 0 := by
    refine (injective_iff_map_eq_zero (i.rTensor N)).1
      (Module.Flat.rTensor_preserves_injective_linearMap i hi) _ ?_
    rw [← LinearMap.comp_apply, LinearMap.rTensor_comp_lTensor, ← LinearMap.lTensor_comp_rTensor,
      LinearMap.comp_apply, hx, map_zero]
  obtain ⟨y, rfl⟩ := (lTensor_exact A hfg hg x).1 h₁
  have h₂ : i.rTensor L y = 0 := by
    refine (injective_iff_map_eq_zero (f.lTensor B)).1
      (LinearMap.lTensor_injective_of_exact_of_flat g hg f hf hfg B) _ ?_
    rw [← LinearMap.comp_apply, LinearMap.lTensor_comp_rTensor, ← LinearMap.rTensor_comp_lTensor,
      LinearMap.comp_apply, hx]
  rw [(injective_iff_map_eq_zero (i.rTensor L)).1
    (Module.Flat.rTensor_preserves_injective_linearMap i hi) _ h₂, map_zero]

/-- For a bounded complex of flat modules with flat cohomology above degree `i`, the cokernels of
the differentials into degrees above `i` are flat (§0.6). -/
theorem flat_quotient_range_of_flat_homology (K : CochainComplex (ModuleCat.{u} R) ℕ)
    (N : ℕ) (hN : ∀ n, N ≤ n → Limits.IsZero (K.X n)) [∀ n, Module.Flat R (K.X n)] (i : ℕ)
    (hi : ∀ j, i < j → Module.Flat R (K.homology j)) (j : ℕ) (hj : i ≤ j) :
    Module.Flat R (K.X (j + 1) ⧸ LinearMap.range (K.d j (j + 1)).hom) := by
  obtain ⟨m, hm⟩ : ∃ m, N ≤ j + 1 + m := ⟨N, by omega⟩
  induction m generalizing j with
  | zero =>
    have := ModuleCat.subsingleton_of_isZero (hN (j + 1) hm)
    have : Subsingleton (K.X (j + 1) ⧸ LinearMap.range (K.d j (j + 1)).hom) :=
      (Submodule.mkQ_surjective _).subsingleton
    infer_instance
  | succ m ih =>
    have := ih (j + 1) (by omega) (by omega)
    have := hi (j + 1) (by omega)
    have := (LinearMap.range (K.d (j + 1) (j + 1 + 1)).hom).flat_of_flat_quotient
    have := Module.Flat.of_linearEquiv
      (HomologicalComplex.homologyLinearEquiv K (i := j) (j := j + 1) (k := j + 1 + 1)
        (by simp) (by simp)).symm
    let d := (K.d j (j + 1)).hom
    let e := (K.d (j + 1) (j + 1 + 1)).hom
    have hde : LinearMap.range d ≤ LinearMap.ker e := by
      rintro _ ⟨x, rfl⟩
      exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (K.d_comp_d j (j + 1) (j + 1 + 1))) x
    refine flat_of_exact (((LinearMap.ker e).map (LinearMap.range d).mkQ).subtype)
      ((LinearMap.range d).liftQ e.rangeRestrict (by simpa using hde))
      (Submodule.injective_subtype _) ?_ ?_
    · rw [LinearMap.exact_iff, Submodule.range_subtype, Submodule.ker_liftQ,
        LinearMap.ker_rangeRestrict]
    · rw [← LinearMap.range_eq_top, Submodule.range_liftQ, LinearMap.range_rangeRestrict]

/-- For a bounded complex of flat modules with flat cohomology above degree `i`, cohomology in
degree `i` commutes with every base change (§0.6). There is no hypothesis on degree `i` itself. -/
theorem homologyBaseChange_bijective_of_flat_homology (K : CochainComplex (ModuleCat.{u} R) ℕ)
    (N : ℕ) (hN : ∀ n, N ≤ n → Limits.IsZero (K.X n)) [∀ n, Module.Flat R (K.X n)] (i : ℕ)
    (hi : ∀ j, i < j → Module.Flat R (K.homology j)) (S : Type u) [CommRing S] [Algebra R S] :
    Function.Bijective (K.homologyBaseChange (i := i) (j := i + 1) rfl (by simp) S) := by
  have := flat_quotient_range_of_flat_homology K N hN i hi i le_rfl
  exact K.homologyBaseChange_bijective_of_flat_quotient _ _ S

end FlatComplexes

/-! ## Induction in all degrees (§0.9) -/

section Induction

open TauCeti

attribute [local instance] Comodule.cofree

variable {R : Type u} [CommRing R]
  {C D : Type u} [AddCommGroup C] [Module R C] [Coalgebra R C] [Module.Flat R C]
  [AddCommGroup D] [Module R D] [Coalgebra R D] [Module.Flat R D]

/-- The right derived functors `R^i ind` of cotensor induction along a map of flat coalgebras
(§0.9). -/
noncomputable abbrev derivedInduction (f : C →ₗc[R] D) (i : ℕ) :
    ComoduleCat.{u, u, u} R D ⥤ ComoduleCat.{u, u, u} R C :=
  (ComoduleCat.inducedFunctor f).rightDerived i

instance additive_cofreeFunctor : (ComoduleCat.cofreeFunctor.{u, u, u} R D).Additive where
  map_add {X Y f g} := by
    apply Comodule.Hom.toLinearMap_injective
    exact LinearMap.rTensor_add D f.hom g.hom

/-- Tensoring with a flat coalgebra is exact. -/
instance preservesHomology_cofreeFunctor :
    (ComoduleCat.cofreeFunctor.{u, u, u} R D).PreservesHomology := by
  apply Functor.preservesHomology_of_map_exact
  intro S hS
  apply (S.map (ComoduleCat.cofreeFunctor R D)).comoduleCat_exact_iff_function_exact.mpr
  exact Module.Flat.rTensor_exact D (f := S.f.hom) (g := S.g.hom)
    ((ShortComplex.ShortExact.moduleCat_exact_iff_function_exact S).mp hS)

/-- Induction of a cofree comodule is cofree, naturally in all linear maps of coefficients. -/
noncomputable def inducedCofreeIso (f : C →ₗc[R] D) :
    ComoduleCat.cofreeFunctor.{u, u, u} R D ⋙ ComoduleCat.inducedFunctor f ≅
      ComoduleCat.cofreeFunctor R C :=
  Adjunction.rightAdjointUniq
    ((ComoduleCat.inducedAdjunction f).comp (ComoduleCat.cofreeAdjunction R D))
    (ComoduleCat.cofreeAdjunction R C)

/-- Cofree comodules are acyclic for induction, over every commutative ring (§0.9). The module `M`
need not be injective. -/
theorem isZero_derivedInduction_cofree (f : C →ₗc[R] D) (M : ModuleCat.{u} R) (i : ℕ) :
    Limits.IsZero ((derivedInduction f (i + 1)).obj (ComoduleCat.cofree R D M)) := by
  have : (ComoduleCat.cofreeFunctor.{u, u, u} R D).PreservesInjectiveObjects :=
    ⟨fun {X} _ ↦ Injective.injective_of_adjoint (ComoduleCat.cofreeAdjunction R D) X⟩
  exact ((ComoduleCat.cofreeFunctor.{u, u, u} R C).isZero_rightDerived_succ M i).of_iso
    ((Functor.rightDerivedCompIso (ComoduleCat.cofreeFunctor.{u, u, u} R C) (𝟭 _)
      (ComoduleCat.cofreeFunctor.{u, u, u} R D) (ComoduleCat.inducedFunctor f)
      (Functor.rightUnitor _ ≪≫ (inducedCofreeIso f).symm) (i + 1)).app M).symm

end Induction

/-! ## Weights and binomial coefficients (§§0.11–0.12) -/

section Weights

open TauCeti RootPairing

variable {ι M N : Type*} [AddCommGroup M] [AddCommGroup N] (P : RootPairing ι ℤ M N) (b : P.Base)

/-- The integer `n_β(x) = ⟨x, β^∨⟩ + ht(β^∨)` (§0.11). The height is that of the coroot. If `ρ` is
defined, this is `⟨x + ρ, β^∨⟩`. -/
noncomputable def shiftedPairing (x : M) (i : ι) : ℤ := P.coroot' i x + b.flip.height i

variable [Finite ι] [P.IsCrystallographic] [P.IsReduced] [P.flip.IsReduced]

/-- `2 n_β(x) = ⟨2x + 2ρ, β^∨⟩` (§0.11). -/
theorem two_mul_shiftedPairing (x : M) (i : ι) :
    2 * shiftedPairing P b x i = P.coroot' i ((2 : ℤ) • x + twoWeylVector P b) := by
  rw [map_add, map_smul, coroot'_twoWeylVector_eq_two_mul_height_flip, shiftedPairing, mul_add,
    smul_eq_mul, Int.cast_id]

/-- The dot action on `M` without division by two: `w • x = w x - ∑ β`, over the positive roots `β`
with `w⁻¹ β` negative (§0.11). Tau Ceti has it as `RootPairing.latticeDotAction`. -/
noncomputable def dotAction (w : P.weylGroup) (x : M) : M :=
  w • x - ∑ i ∈ inversionsFinset P b w⁻¹, P.root i

/-- `2 (w • x) + 2ρ = w (2x + 2ρ)` (§0.11). -/
theorem two_smul_dotAction_add (w : P.weylGroup) (x : M) :
    (2 : ℤ) • dotAction P b w x + twoWeylVector P b = w • ((2 : ℤ) • x + twoWeylVector P b) := by
  have h := smul_twoWeylVector_sub_twoWeylVector P b w
  rw [smul_add, smul_comm w (2 : ℤ) x, dotAction, smul_sub, sub_eq_iff_eq_add.mp h, neg_smul]
  abel

/-- `n_{wβ}(w • x) = n_β(x)` (§0.11). -/
theorem shiftedPairing_dotAction (w : P.weylGroup) (x : M) (i : ι) :
    shiftedPairing P b (dotAction P b w x) (P.weylGroupToPerm w i) = shiftedPairing P b x i := by
  have h := two_mul_shiftedPairing P b (dotAction P b w x) (P.weylGroupToPerm w i)
  rw [two_smul_dotAction_add, RootPairing.coroot'_weylGroupToPerm_smul,
    ← two_mul_shiftedPairing] at h
  omega

/-- The dot reflection `x ↦ x - n_β(x) β` (§0.11). For `β` simple this is `x - (⟨x, β^∨⟩ + 1) β`. -/
noncomputable def dotReflection (i : ι) (x : M) : M := x - shiftedPairing P b x i • P.root i

/-- The reflection in any root `β` acts by `s_β • x = x - n_β(x) β` (§0.11). -/
theorem dotAction_ofIdx (i : ι) (x : M) :
    dotAction P b (RootPairing.weylGroup.ofIdx P i) x = dotReflection P b i x := by
  have : Module.IsReflexive ℤ M := .of_isPerfPair P.toLinearMap
  refine smul_right_injective M (two_ne_zero : (2 : ℤ) ≠ 0) (add_right_cancel
    (b := twoWeylVector P b) ?_)
  simp only
  rw [two_smul_dotAction_add, RootPairing.weylGroup.ofIdx_smul, RootPairing.Equiv.reflection_smul,
    RootPairing.reflection_apply, ← two_mul_shiftedPairing, dotReflection, mul_smul, smul_sub]
  abel

/-- At a simple root, `n_α(x) = ⟨x, α^∨⟩ + 1` (§0.11). -/
theorem shiftedPairing_of_mem_support {i : ι} (hi : i ∈ b.support) (x : M) :
    shiftedPairing P b x i = P.coroot' i x + 1 := by
  rw [shiftedPairing, show b.flip.height i = 1 from b.flip.height_one_of_mem_support hi]

/-- `x` is fixed by the dot reflection in `β` if and only if `n_β(x) = 0` (§0.11). -/
theorem dotReflection_eq_self_iff (i : ι) (x : M) :
    dotReflection P b i x = x ↔ shiftedPairing P b x i = 0 := by
  have : Module.IsReflexive ℤ M := .of_isPerfPair P.toLinearMap
  rw [dotReflection, sub_eq_self, smul_eq_zero, or_iff_left (P.ne_zero i)]

/-- The step of the Borel–Weil–Bott algorithm (§0.11): if `α` is simple and `n_α(x) < 0`, the set of
positive roots with `n_β < 0` loses `α`, and the rest is moved by `s_α`. -/
theorem setOf_shiftedPairing_dotReflection_neg {i : ι} (hi : i ∈ b.support) (x : M)
    (hx : shiftedPairing P b x i < 0) :
    {j | b.IsPos j ∧ shiftedPairing P b (dotReflection P b i x) j < 0} =
      P.reflectionPerm i '' ({j | b.IsPos j ∧ shiftedPairing P b x j < 0} \ {i}) := by
  have key (j : ι) : shiftedPairing P b (dotReflection P b i x) (P.reflectionPerm i j) =
      shiftedPairing P b x j := by
    rw [← dotAction_ofIdx, ← RootPairing.weylGroupToPerm_ofIdx_apply, shiftedPairing_dotAction]
  have hself : ∀ j, P.reflectionPerm i (P.reflectionPerm i j) = j := fun j ↦ by simp
  -- The simple root itself leaves the set: its shifted pairing becomes `-n_α(x) > 0`.
  have hne : ¬ shiftedPairing P b (dotReflection P b i x) i < 0 := by
    rw [shiftedPairing_of_mem_support P b hi] at hx ⊢
    rw [dotReflection, shiftedPairing_of_mem_support P b hi, map_sub, map_smul,
      RootPairing.root_coroot'_eq_pairing, P.pairing_same, smul_eq_mul]
    omega
  ext j
  simp only [Set.mem_ofPred_eq, Set.mem_image, Set.mem_sdiff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨hj, hn⟩
    have hji : j ≠ i := fun h ↦ hne (h ▸ hn)
    refine ⟨P.reflectionPerm i j, ⟨⟨hj.reflectionPerm hi hji, ?_⟩, ?_⟩, hself j⟩
    · rwa [← key, hself]
    · exact reflectionPerm_ne_of_mem_posRoots P b hi ((mem_posRoots P b j).2 hj)
  · rintro ⟨k, ⟨⟨hk, hn⟩, hki⟩, rfl⟩
    exact ⟨hk.reflectionPerm hi hki, by rwa [key]⟩

/-- A regular weight has a unique dominant dot conjugate (§0.11). -/
theorem existsUnique_dotAction_mem_dominantChamber (x : M)
    (hx : ∀ i, shiftedPairing P b x i ≠ 0) :
    ∃! w : P.weylGroup, dotAction P b w x ∈ dominantChamber P b := by
  have hopen (w : P.weylGroup) : dotAction P b w x ∈ dominantChamber P b ↔
      w • ((2 : ℤ) • x + twoWeylVector P b) ∈ openDominantChamber P b := by
    rw [mem_dominantChamber, mem_openDominantChamber]
    refine forall₂_congr fun i hi ↦ ?_
    have h := two_mul_shiftedPairing P b (dotAction P b w x) i
    have hht : b.flip.height i = 1 := b.flip.height_one_of_mem_support hi
    rw [two_smul_dotAction_add, shiftedPairing, hht] at h
    omega
  have hreg : IsRegularWeight P ((2 : ℤ) • x + twoWeylVector P b) := by
    refine (isRegularWeight_iff P _).2 fun i ↦ ?_
    rw [← two_mul_shiftedPairing]
    have := hx i
    omega
  have := P.finite_weylGroup_of_base b
  obtain ⟨w, hw⟩ := exists_mem_dominantChamber_of_finite_weylGroup P b
    ((2 : ℤ) • x + twoWeylVector P b)
  have hw' := mem_openDominantChamber_of_isRegularWeight P b hw
    ((isRegularWeight_smul P w _).2 hreg)
  refine ⟨w, (hopen w).2 hw', fun v hv ↦ ?_⟩
  have h : v * w⁻¹ = 1 := eq_one_of_smul_mem_dominantChamber P b (v * w⁻¹) hw' (by
    rw [mul_smul, inv_smul_smul]
    exact openDominantChamber_subset_dominantChamber P b ((hopen v).1 hv))
  exact mul_inv_eq_one.1 h

/-- If `w • x` is dominant, the inversions of `w` are the positive roots with `n_β(x) < 0`, so there
are `ℓ(w)` of them by `TauCeti.length_weylCoxeterSystem_eq` (§0.11). -/
theorem inversions_eq_of_dotAction_mem_dominantChamber (w : P.weylGroup) (x : M)
    (hw : dotAction P b w x ∈ dominantChamber P b) :
    inversions P b w = {i | b.IsPos i ∧ shiftedPairing P b x i < 0} := by
  have hopen : (2 : ℤ) • dotAction P b w x + twoWeylVector P b ∈ openDominantChamber P b := by
    rw [mem_openDominantChamber]
    intro i hi
    have h := two_mul_shiftedPairing P b (dotAction P b w x) i
    have hht : b.flip.height i = 1 := b.flip.height_one_of_mem_support hi
    have h' := (mem_dominantChamber P b _).1 hw i hi
    rw [shiftedPairing, hht] at h
    omega
  ext i
  rw [mem_inversions, Set.mem_ofPred_eq]
  refine and_congr_right fun _ ↦ ?_
  have h := two_mul_shiftedPairing P b (dotAction P b w x) (P.weylGroupToPerm w i)
  rw [shiftedPairing_dotAction] at h
  constructor
  · intro hneg
    have := coroot'_neg_of_mem_negRoots P b hopen ((mem_negRoots P b _).2 hneg)
    omega
  · intro hneg hpos
    have := coroot'_pos_of_mem_posRoots P b hopen ((mem_posRoots P b _).2 hpos)
    omega

end Weights

section Copairing

variable (R : Type*) [CommRing R]

/-- The binary copairing `(x ⊗ y - y ⊗ x) ^ d` in `Sym W ⊗ Sym W` (§0.12). -/
theorem swap_pow {W : Type*} [AddCommGroup W] [Module R W] (x y : W) (d : ℕ) :
    (SymmetricAlgebra.ι R W x ⊗ₜ[R] SymmetricAlgebra.ι R W y -
        SymmetricAlgebra.ι R W y ⊗ₜ[R] SymmetricAlgebra.ι R W x) ^ d =
      ∑ i ∈ Finset.range (d + 1), ((-1) ^ i * (d.choose i : R)) •
        ((SymmetricAlgebra.ι R W x ^ (d - i) * SymmetricAlgebra.ι R W y ^ i) ⊗ₜ[R]
          (SymmetricAlgebra.ι R W x ^ i * SymmetricAlgebra.ι R W y ^ (d - i))) := by
  rw [sub_eq_neg_add, add_pow]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [neg_pow (SymmetricAlgebra.ι R W y ⊗ₜ[R] SymmetricAlgebra.ι R W x),
    Algebra.TensorProduct.tmul_pow, Algebra.TensorProduct.tmul_pow, mul_assoc,
    mul_assoc, ← mul_assoc (_ ⊗ₜ _), Algebra.TensorProduct.tmul_mul_tmul, mul_smul,
    mul_comm (SymmetricAlgebra.ι R W y ^ i)]
  rw [Nat.cast_smul_eq_nsmul, nsmul_eq_mul, mul_comm (_ ⊗ₜ[R] _)]
  rcases neg_one_pow_eq_or ℤ i with h | h
  · rw [neg_one_pow_eq_one_iff_even (by decide)] at h
    rw [h.neg_one_pow, h.neg_one_pow, one_mul, one_smul]
  · rw [neg_one_pow_eq_neg_one_iff_odd (by decide)] at h
    rw [h.neg_one_pow, h.neg_one_pow, neg_one_mul, neg_one_smul]

/-- The matrix of the binary copairing in the bases of monomials: row `i` is `x ^ (d - i) y ^ i`,
column `j` is `x ^ (d - j) y ^ j` (§0.12). -/
def binaryCopairingMatrix (d : ℕ) : Matrix (Fin (d + 1)) (Fin (d + 1)) R :=
  fun i j ↦ if (i : ℕ) + j = d then (-1) ^ (i : ℕ) * (d.choose i : R) else 0

/-- The binary copairing is perfect if and only if all `binom(d, i)` are invertible (§0.12). -/
theorem isUnit_det_binaryCopairingMatrix_iff (d : ℕ) :
    IsUnit (binaryCopairingMatrix R d).det ↔ ∀ i ≤ d, IsUnit (d.choose i : R) := by
  have h : binaryCopairingMatrix R d = (Matrix.diagonal fun i : Fin (d + 1) ↦
      (-1 : R) ^ (i : ℕ) * (d.choose i : R)).submatrix id Fin.revPerm := by
    ext i j
    simp only [binaryCopairingMatrix, Matrix.submatrix_apply, id_eq, Matrix.diagonal_apply,
      Fin.revPerm_apply, Fin.ext_iff, Fin.val_rev]
    congr 1
    apply propext
    omega
  have hs : IsUnit (((Equiv.Perm.sign (Fin.revPerm (n := d + 1)) : ℤˣ) : ℤ) : R) :=
    (Units.isUnit _).map (Int.castRingHom R)
  rw [h, Matrix.det_permute', Matrix.det_diagonal, IsUnit.mul_iff, and_iff_right hs,
    IsUnit.prod_univ_iff]
  simp only [IsUnit.mul_iff, (isUnit_one.neg.pow _ : IsUnit ((-1 : R) ^ _)), true_and]
  exact ⟨fun h i hi ↦ h ⟨i, Nat.lt_succ_of_le hi⟩, fun h i ↦ h i (Nat.le_of_lt_succ i.2)⟩

/-- All binomial coefficients `binom(d, i)` with `d < m` are invertible if and only if `(m - 1)!` is
(§0.12). -/
theorem forall_isUnit_choose_iff (m : ℕ) (hm : 1 ≤ m) :
    (∀ d < m, ∀ i ≤ d, IsUnit (d.choose i : R)) ↔ IsUnit ((m - 1).factorial : R) := by
  constructor
  · intro h
    obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
    rw [Nat.add_sub_cancel]
    clear hm
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.factorial_succ, Nat.cast_mul]
      refine IsUnit.mul ?_ (ih fun d hd ↦ h d (by omega))
      simpa using h (n + 1) (by omega) 1 (by omega)
  · intro h d hd i hi
    exact isUnit_of_dvd_unit (Nat.cast_dvd_cast
      ((Dvd.intro_left _ ((Nat.choose_mul_factorial_mul_factorial hi).symm.trans
        (by rw [mul_assoc, mul_comm])).symm).trans
        (Nat.factorial_dvd_factorial (by omega : d ≤ m - 1)))) h

/-- Over a field of characteristic `p`, all `binom(d, i)` with `i ≤ d` are invertible if and only if
`d + 1 = c p ^ r` with `1 ≤ c < p` (§0.12). -/
theorem forall_isUnit_choose_iff_of_charP (k : Type*) [Field k] (p : ℕ) [Fact p.Prime] [CharP k p]
    (d : ℕ) : (∀ i ≤ d, IsUnit (d.choose i : k)) ↔
      ∃ c r : ℕ, 1 ≤ c ∧ c < p ∧ d + 1 = c * p ^ r := by
  have hp : p.Prime := Fact.out
  simp only [isUnit_iff_ne_zero, ne_eq, CharP.cast_eq_zero_iff k p, Nat.forall_not_dvd_choose_iff]
  constructor
  · rintro ⟨a, ha, m, h⟩
    rcases (Nat.succ_le_of_lt ha).lt_or_eq with h' | h'
    · exact ⟨a + 1, m, by omega, h', h⟩
    · exact ⟨1, m + 1, le_rfl, hp.one_lt, by rw [h, one_mul, pow_succ', ← h']⟩
  · rintro ⟨c, r, hc, hc', h⟩
    exact ⟨c - 1, by omega, r, by rw [h, Nat.sub_add_cancel hc]⟩

end Copairing

end TauCetiRoadmap.HomogeneousBorelWeilBott
