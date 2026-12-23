# Roadmap: the Borel–Weil–Bott theorem for flag bundles of a split reductive group

**Summary.** The Borel–Weil–Bott theorem computes the cohomology of homogeneous vector bundles on the
flag varieties of a reductive group. The main target of this roadmap is the theorem in families. Let
`G` be a split reductive group, `Q` a parabolic subgroup and `𝒫 → S` a `G`-torsor on a scheme. A
representation `V` of `Q` gives a sheaf `𝓔(V) = 𝒫 ×^Q V` on the flag bundle `𝒫/Q`, and the roadmap
computes its higher direct images on `S`. When `S` is a point these are the cohomology groups of a
homogeneous bundle on `G/Q`, with their action of `G`. When `G = GL_n` they are the direct images on
the flag bundles of a vector bundle.

Borel and Weil realized the irreducible representations of a compact Lie group in the sections of line
bundles on its flag manifold. Serre reported their unpublished work to the Bourbaki seminar in May
1954. In 1957 Bott treated homogeneous vector bundles and all their cohomology. For an irreducible
representation of a parabolic subgroup over `ℂ`, at most one cohomology group is nonzero. It is an
irreducible representation of `G`, and the Weyl group determines both its degree and its highest
weight. Demazure gave algebraic proofs in 1968 and 1976. The second takes two pages. It moves from one
weight to the next along the projections from `G/B` to the quotients by the minimal parabolic
subgroups, whose fibres are projective lines. Lurie's account isolates this step as a statement about
any `ℙ¹`-bundle over a complex base.

In characteristic `p` the theorem fails. Mumford found the first line bundle on a flag variety with
two nonzero cohomology groups, for `SL₃`. The dominant weights behave well in every characteristic.
Kempf proved in 1976 that their higher cohomology vanishes, and Andersen and Haboush soon found short
proofs using the Frobenius morphism. Andersen also studied the cohomology over `ℤ`. In rank one he
found integral maps in both directions between the two groups that Bott's theorem compares. Their
composites are multiplication by a factorial, which shows what has to be inverted.

The theorem is often used in families. Weyman states it for the flag bundles of a vector bundle in
characteristic zero, and computes syzygies with it. Kapranov, and later Kuznetsov and Polishchuk, used
it to find exceptional collections on homogeneous spaces. Snowden and Wiles used the sections of
dominant line bundles over a general base to lift representations of small norm from characteristic
`p`, as a step towards their theorem on the images of Galois representations. The setting for all of
these is the theory of reductive group schemes in SGA 3, retold by Conrad, where `G/Q` is
smooth and proper over any base. This roadmap proves the theorem in that setting. The base and the
torsor are arbitrary, and the only condition is that certain binomial coefficients are invertible.

The main theorems in this roadmap are the following:

1. *Reflection on a `ℙ¹`-fibration.* Let `p : X → Y` be a morphism that becomes the projective
   bundle of a rank-two bundle on a flat cover of `Y`, with relative canonical bundle `ω`, and let
   `L` be a line bundle on `X` of degree `d ≥ 0` on the fibres. There is a canonical map
   `θ_L : R¹p_*(L ⊗ ω^{d+1}) → p_*L`, compatible with base change and with isomorphisms of `(p, L)`.
   It is an isomorphism exactly when the binomial coefficients `binom(d, i)` are invertible on `Y`.
   No rank-two bundle on `Y`, no line bundle of degree one on `X` and no hypothesis on `Y` is needed.
2. *Direct images of associated modules.* Let `G` and a closed subgroup `H` be flat and affine over
   a ring `R`, and `f : 𝒫/H → S` the quotient of a `G`-torsor, assumed to be a scheme. If `S` is
   flat over `R`, then `R^i f_*(𝒫 ×^H V) ≅ 𝒫 ×^G R^i ind_H^G V` for every representation `V` of `H`
   and every `i`.
3. *Bott's theorem for line bundles.* Let `h : 𝒫/B⁻ → S` be the full flag bundle and `λ` a character
   of the maximal torus. Suppose that `(m − 1)!` is invertible on `S`, where `m ≥ 1` is an integer
   with `|⟨λ + ρ, β^∨⟩| ≤ m` for every root `β`. If some `⟨λ + ρ, β^∨⟩` is zero, all `R^q h_*𝓛(λ)`
   vanish. Otherwise let `w` be the Weyl group element with `μ = w(λ + ρ) − ρ` dominant. Then
   `R^q h_*𝓛(λ) = 0` for `q ≠ ℓ(w)`, and `R^{ℓ(w)}h_*𝓛(λ) ≅ h_*𝓛(μ)` is the bundle attached to
   the induced module `∇(μ)`.
4. *Bott's theorem on `G/Q`.* Under the same hypothesis, for `λ` dominant for the Levi subgroup of
   `Q`, the same rule computes the direct images along `𝒫/Q → S` of the bundle of the
   `Q`-representation induced from `λ`. Over a field of characteristic zero these are all the
   irreducible representations of `Q`.
5. *Dominant weights over every base.* If `λ` is dominant for `G`, then with no condition on `S` the
   higher direct images of `𝓛(λ)` on `𝒫/B⁻`, and of the bundle in item 4 on `𝒫/Q`, vanish. The direct
   image is the bundle attached to `∇(λ)` over `ℤ`. This rests on Kempf's vanishing theorem.
6. *Representations of small norm.* Let `k` be a field of characteristic `p > 0` and `V` a
   finite-dimensional representation of `G` over `k`. Suppose that `⟨ν + ρ, β^∨⟩ ≤ p` for every dominant
   weight `ν` of `V` and every positive root `β`. Then `V` is a direct sum of simple modules `∇(ν)`, and
   it lifts to characteristic zero. If a lattice in an irreducible representation in characteristic
   zero satisfies the same bound, its reduction modulo `p` is irreducible.

Items 1 and 2 are independent. The first makes the calculation and works over every base. The second
identifies the answer with a representation, and extends the calculation from line bundles to
arbitrary representations and complexes. Items 3 and 5 overlap in the dominant weights to which item 3
applies, and neither contains the other. Every scheme over `ℚ` is flat over `ℚ` and satisfies the
hypothesis of item 3, so in characteristic zero no restriction remains. Item 6 is deduced from item 3.
Bott's theorem and Serre duality give two descriptions of one cohomology group, and comparing them shows
that `∇(ν)` is simple.

Item 6 supplies [PotentialModularityAndCompatibleSystems](../PotentialModularityAndCompatibleSystems/README.md),
whose theorem on residual irreducibility needs the reductions of finitely many highest-weight modules to
be irreducible at large primes.
[LieGroups](../RepresentationTheory/LieGroups/README.md) asks for the theorem for line bundles on the
flag manifold of a complex group, with an analytic proof of dominant vanishing. Here the proof is
algebraic, the base is arbitrary, and `G/Q` and bundles of higher rank are added.
[SchubertGeometry](../SchubertGeometry/README.md) supplies the schemes `G/Q` and their twisted forms,
the minimal parabolics, and Kempf's theorem. The associated-module functor comes from
[AutomorphicBundles](../AutomorphicBundles/README.md), and induction and the modules `∇(λ)` from
[ReductiveGroups](../ReductiveGroups/README.md). The direct images on a projective bundle come from
[SchemeKTheoryOperations](../SchemeKTheoryOperations/README.md).

Layer 1 treats `ℙ¹`-fibrations and uses no group. Layer 2 treats associated modules and their direct
images for an arbitrary torsor. Layer 3 describes flag bundles of a torsor and their rank-one
projections. Layer 4 proves Bott's theorem for line bundles, and Layer 5 on `G/Q`. Layer 6 compares the
result with the complex theorem and with flag bundles of vector bundles. Layer 7 applies it to
representations in characteristic `p`.

## Conventions

**Groups.** `R` is a commutative ring. Group schemes over `R` are affine, with coordinate Hopf
algebra `O(G)`. A representation of `G` is an `O(G)`-comodule, with no finiteness condition.
`ind_H^G` is the cotensor induction of ReductiveGroups §1.1, and `R^i ind_H^G` its right derived
functors, for `O(G)` and `O(H)` flat over `R`.

**Split groups.** `G` is split reductive over `ℤ` or over a named ring, with split maximal torus `T`,
character lattice `X`, positive roots `Φ⁺` and simple roots `Δ`. `B⁻ ⊇ T` is the Borel subgroup with
roots `−Φ⁺`. Parabolic subgroups `Q` contain `B⁻`, with Levi subgroup `L ⊇ T`, unipotent radical `U`
and simple roots `J ⊆ Δ` of `L`. For `α ∈ Δ`, `P_α` is the parabolic with `J = {α}`. Put
`N = |Φ⁺|`.

**Weights.** `ρ` is the half-sum of the positive roots. It may lie outside `X`, but `⟨ρ, β^∨⟩` is an
integer for every root `β` and equals `1` for `β` simple. The dot action is
`s_α • λ = λ − (⟨λ, α^∨⟩ + 1)α`, which preserves `X`.

**Torsors and associated modules.** A `G`-torsor `𝒫 → S` is for the fpqc topology, with `G` acting
on the right. `𝓔(V) = 𝒫 ×^H V` is the quotient of `𝒫 × V` by `(th, v) ∼ (t, hv)`. A section is a
function with `f(th) = h^{-1}f(t)`. For a character `λ ∈ X`, extended to `B⁻`, `𝓛(λ) = 𝓔(λ)`. On
`SL₂/B⁻ = ℙ¹` the fundamental weight gives `𝒪(1)`. This is SchubertGeometry's `L(λ)`. LieGroups uses
`B⁺` and `L_μ`, which corresponds to `𝓛(−w₀μ)`.

**Projective bundles.** `ℙ(W)` classifies rank-one quotients of `W`, so `π_*𝒪(1) = W`.

**Cohomology.** `R^q f_*` is `AlgebraicGeometry.Scheme.Hom.higherDirectImage`. An isomorphism is
*natural* if it commutes with isomorphisms of the data and with base change of the base scheme.

## Layer 1: `ℙ¹`-fibrations

This layer uses no group and no hypothesis on the base. It owns the theorem for a general
`ℙ¹`-fibration. For the projections `G/B⁻ → G/P_α` the torus characters on the fibres and the Demazure
operators are SchubertGeometry §3.3.

### 1.1 Fibrations and fibre degree

A *`ℙ¹`-fibration* is a quasi-compact and quasi-separated morphism `p : X → Y` for which there are
flat morphisms `Y_i → Y`, forming an fpqc cover, and bundles `W_i` of rank two on `Y_i`, with
`X ×_Y Y_i ≅ ℙ(W_i)` over `Y_i`. A line bundle `L` on `X` has *fibre degree* `d` if, for some such
cover, it becomes isomorphic to `𝒪(d)`. Prove:

- The definition is stable under base change. `p` is smooth and proper of relative dimension `1`, and
  `ω = Ω_p` has fibre degree `−2`.
- Fibre degrees add under tensor product and change sign under duals.
- If `L` has fibre degree `0`, then `p_*L` is a line bundle and `p^*p_*L ≅ L`.
- If `d ≥ 0`, then `p_*L` is locally free of rank `d + 1` and `R^q p_*L = 0` for `q > 0`. If `d = −1`,
  all `R^q p_*L` vanish. If `d ≤ −2`, then `R¹p_*L` is locally free of rank `−d − 1` and the others
  vanish. All of this commutes with every base change.
- `R^q p_*F = 0` for `q ≥ 2` and every quasi-coherent `F`.
- *Rank-two models.* `X ≅ ℙ(W)` over `Y` for a rank-two bundle `W` on `Y` if and only if `X` carries a
  line bundle of odd fibre degree. If `L` has degree `2a + 1`, take `W = p_*(L ⊗ ω^{a})`.

*Route.* Each statement holds on the cover by the formula for a projective bundle, and descends by
flat base change and fpqc descent of vanishing and of local freeness. The theorem on cohomology and
base change is not used, because the cover is part of the data. That a smooth proper morphism with
geometric fibres `ℙ¹` is such a fibration is true, but is not a target.

*Needs:* SchemeKTheoryOperations §5.3; SchemeAndStackFoundations §§1.1 and 2.6; Tau Ceti
`CategoryTheory.IsPullback.isIso_higherDirectImageBaseChange_app`,
`AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_of_mem_fpqcTopology`.

**Checks.**

- The conic `x² + y² + z² = 0` over `ℝ` is a `ℙ¹`-fibration over `Spec ℝ`. It has no line bundle of
  odd degree, and it is not `ℙ(W)`.
- `𝒪(1) ⊗ π^*N` on `ℙ(W)` has fibre degree `1` for every line bundle `N`, by refining the cover.
- `𝔸¹ → Spec k` and `ℙ² → Spec k` are not `ℙ¹`-fibrations.

### 1.2 The trace

Let `p : X → Y` be a `ℙ¹`-fibration, `pr₂ : X ×_Y X → X` the second projection and `Δ` the diagonal,
an effective Cartier divisor that is a section of `pr₂`. Prove:

- The residue sequence `0 → ω_{pr₂} → ω_{pr₂}(Δ) → Δ_*𝒪_X → 0` is exact.
- Its connecting map `𝒪_X → R¹pr_{2*}ω_{pr₂} ≅ p^*R¹p_*ω` is an isomorphism, since `ω_{pr₂}(Δ)` has
  fibre degree `−1`. Applying `p_*` gives `𝒪_Y ≅ R¹p_*ω`. Its inverse is the *trace*
  `tr_p : R¹p_*ω ≅ 𝒪_Y`.
- `tr_p` is natural. On `ℙ¹_R` it is, up to a universal sign to be determined and recorded, Tau Ceti's
  `cohomologyOneDifferentialsLinearEquiv`.

*Needs:* §1.1; SchemeAndStackFoundations §2.6; Tau Ceti `EffectiveCartierDivisor` with its canonical
section, its conormal sheaf and the divisor of a section of a smooth curve,
`TauCeti.AlgebraicGeometry.projectiveLine.cohomologyOneDifferentialsLinearEquiv`.

**Checks.**

- The trace is defined for the real conic, where no coordinates exist.
- It is invariant under every automorphism of `X` over `Y`. A formula in coordinates that changed sign
  under `t ↦ 1/t` would fail this.

### 1.3 Duality

Let `L` have fibre degree `d ≥ 0` on a `ℙ¹`-fibration, and let `A` be a line bundle of fibre degree
`−2`. Prove that the pairing `p_*L ⊗ R¹p_*(L^∨ ⊗ A) → R¹p_*A` induces natural isomorphisms

    R¹p_*(L^∨ ⊗ A) ≅ (p_*L)^∨ ⊗ R¹p_*A,    R¹p_*(L^∨ ⊗ ω) ≅ (p_*L)^∨,

the second by §1.2, and that the other direct images vanish.

*Route.* The evaluation `p^*p_*L → L` is surjective. Its kernel `M` is locally free of rank `d` and is
`𝒪(−1)^d` on the fibres. Dualize and tensor with `A` to get
`0 → L^∨ ⊗ A → p^*(p_*L)^∨ ⊗ A → M^∨ ⊗ A → 0`. The last term is `𝒪(−1)^d` on the fibres, so it has no
direct images. On the cover, `M` is the tensor product of `𝒪(−1)` with a bundle pulled back from the
base, which proves the vanishing by the projection formula. The projection formula gives the result.

*The form of any rank.* If `p` becomes the bundle of rank-one quotients of a bundle of rank `r ≥ 2`,
`L` becomes `𝒪(d)` with `d ≥ 0` and `A` becomes `𝒪(−r)`, then
`R^{r−1}p_*(L^∨ ⊗ A) ≅ (p_*L)^∨ ⊗ R^{r−1}p_*A`. It follows from SchemeKTheoryOperations §5.3 on the
cover. It includes Severi–Brauer schemes. For `r = 2` it gives a second proof.

*Needs:* §§1.1–1.2; SchemeKTheoryOperations §5.3; Tau Ceti
`AlgebraicGeometry.Scheme.Hom.higherDirectImageTensorLeftIso`.

**Checks.**

- `d = 0`: `M = 0` and the statement is the projection formula.
- `X = ℙ(W)`, `L = 𝒪(d)`: `R¹π_*𝒪(−d − 2) ≅ (Sym^d W)^∨ ⊗ (det W)^∨`, over every base.
- The real conic with `L = ω^{-1}`: `H¹(ω²)` is dual to `H⁰(ω^{-1})`, both of dimension `3`.
- This is a duality and not a reflection: `(p_*L)^∨` is not `p_*` of a line bundle in general.

### 1.4 The diagonal map

Let `L` have fibre degree `d ≥ 0` and put `K = L^∨ ⊗ ω^{-d}`, also of fibre degree `d`. Prove:

- The line bundle `(L ⊠ K)(−dΔ)` on `X ×_Y X` has fibre degree `0` for both projections. Its
  restriction to `Δ` is `L ⊗ K ⊗ ω^{d} = 𝒪_X`, since `𝒪(−Δ)|_Δ = ω`. Hence it is canonically trivial.
- So the `d`-th power of the canonical section of `𝒪(Δ)` is a section of `L ⊠ K`. By the Künneth
  isomorphism `Γ(X ×_Y X, L ⊠ K) = Γ(Y, p_*L ⊗ p_*K)` it is a section `c_L` of `p_*L ⊗ p_*K`.
- With §1.3 for `K`, `c_L` defines a natural map

      θ_L : R¹p_*(L ⊗ ω^{d+1}) ≅ (p_*K)^∨ → p_*L.

- On `ℙ(W)` with `x, y` a local basis of `W`, `c_L` is `(x ⊗ y − y ⊗ x)^d`, up to a local generator of
  `(det W)^{-d}`. In the monomial bases it has the entries `(−1)^i binom(d, i)`.
- `θ_L` is an isomorphism if and only if every `binom(d, i)`, `0 ≤ i ≤ d`, is invertible on `Y`. It is
  enough that `d!` is invertible. Over a field of characteristic `p` the condition is
  `d + 1 = c p^k` with `1 ≤ c < p` and `k ≥ 0`.
- For `X = ℙ(W)`, `θ_L` is up to sign the canonical map from divided powers to symmetric powers,
  `Γ^d W → Sym^d W`, `x^{[a]}y^{[b]} ↦ binom(d, a) x^a y^b`, tensored with a line bundle.

The norm `Sym^d W → Γ^d W` gives a map the other way, whose composites with `θ_L` are `±d!`. It is an
isomorphism only if `d!` is invertible, so it is not used here. Some hypothesis is necessary: see the
last Check. The construction from the diagonal is a derivation for this roadmap, with no source known.
Andersen (1983), §3, has the two maps and their composite over `ℤ`.

*Needs:* §§1.1–1.3; Tau Ceti `EffectiveCartierDivisor` with its canonical section.

**Checks.**

- `d = 0`: `θ_L` is the trace, tensored with the line bundle `p_*L`.
- `d = 1`: `θ_L` is an isomorphism over every base.
- `d = 2` in characteristic `2`: the entries are `1, −2, 1` and `θ_L` has rank `2`.
- `d = 3` in characteristic `2`: the entries `1, −3, 3, −1` are units, although `3! = 0`.
- *No isomorphism exists in general.* Let `Y` be a smooth projective curve over an algebraically closed
  field of characteristic `2`, and let `ξ ∈ H¹(Y, 𝒪)` be linearly independent of its Frobenius image.
  Let `0 → 𝒪 → W → 𝒪 → 0` have class `ξ`. For `L = 𝒪(2)` on `ℙ(W)`, `p_*L = Sym²W` has a
  one-dimensional space of sections, and `R¹p_*(L ⊗ ω³) ≅ (Sym²W)^∨` has a space of dimension two.

### 1.5 The reflection

Let `p : X → Y` be a `ℙ¹`-fibration, `g : Y → S` a morphism and `L` a line bundle on `X` of fibre
degree `d ≥ −1`. Prove:

- *One nonzero row.* If `R^q p_*F = 0` for `q ≠ a`, then `R^{q+a}(gp)_*F ≅ R^q g_*(R^a p_*F)` for all
  `q ≥ 0`, and `R^q(gp)_*F = 0` for `q < a`, naturally in `F`. Only `a = 0, 1` are used.
- If `d = −1`, all `R^q(gp)_*L` vanish.
- If `d ≥ 0` and the `binom(d, i)` are invertible on `Y`, then `θ_L` gives natural isomorphisms
  `R^{q+1}(gp)_*(L ⊗ ω^{d+1}) ≅ R^q(gp)_*L` for all `q ≥ 0`, and `(gp)_*(L ⊗ ω^{d+1}) = 0`.
- *Equivariance.* Let a group scheme `Γ` over a scheme `S₀` act on `X` and `Y`, compatibly with `p`,
  and let `L` be `Γ`-linearized. Then `θ_L` is an isomorphism of `Γ`-linearized modules on `Y` when it
  is an isomorphism, and a map of them always.

*Route.* The last statement is naturality of `θ` applied to the two maps `Γ × Y → Y` and to the
isomorphism of pairs given by the action.

*Needs:* §§1.1–1.4; SchemeAndStackFoundations §2.2; Tau Ceti `TauCeti.SchemeAction.LinearizedModules`
and the acyclic Leray comparison in `TauCeti.AlgebraicGeometry.Cohomology.PushforwardAcyclic.Basic`.

**Checks.**

- `Y = S = Spec k`, `Γ = PGL₂`, `L = 𝒪(2) = ω^{-1}` in characteristic `0`: `H¹(ℙ¹, 𝒪(−4))` and
  `H⁰(ℙ¹, 𝒪(2))` are isomorphic to the adjoint representation. No `PGL₂`-linearized line bundle has
  degree `1`, so there is no equivariant rank-two model.
- The unshifted statement fails: `H⁰(𝒪) = k` and `H¹(𝒪) = 0`, while `H¹(ω) = k`.

## Layer 2: Associated modules and their direct images

Throughout, `G` is an affine group scheme over a ring `R`, `S` an `R`-scheme and `𝒫 → S` a
`G`-torsor. The functor `V ↦ 𝒫 ×^G V` from representations of `G` to quasi-coherent modules on `S`,
with its pullback isomorphism to `𝒪_𝒫 ⊗ V`, its rank and its tensor structure, is AutomorphicBundles
§0.4. It is used here for all comodules.

### 2.1 Exactness

For a complex `V′ → V → V″` of representations that is exact on underlying modules, prove:

- `𝒫 ×^G (−)` is right exact.
- `𝒫 ×^G V′ → 𝒫 ×^G V → 𝒫 ×^G V″` is exact if and only if `V′ ⊗_R 𝒪_S → V ⊗_R 𝒪_S → V″ ⊗_R 𝒪_S` is.
- In particular `𝒫 ×^G (−)` is exact if `S` is flat over `R`. It preserves a short exact sequence over
  every `S` if the last term is flat over `R`.

*Route.* Exactness of quasi-coherent modules is detected on an fpqc cover. On a flat cover that
trivializes `𝒫` the two complexes become isomorphic.

*Source:* Jantzen (1985), I.5.11(a), for `G → G/H` with `G` and `H` flat.

*Needs:* AutomorphicBundles §0.4; SchemeAndStackFoundations §1.1.

**Checks.**

- `R = ℤ`, `G` trivial, `S = Spec 𝔽_p`, `0 → ℤ → ℤ → ℤ/p → 0`: the functor is `− ⊗ 𝔽_p`, which is not
  exact.
- `R` a field: exact over every `S`.

### 2.2 Change of group and reductions

Let `G′ → G` be a homomorphism of affine group schemes over `R`, `S′ → S` a morphism, `𝒫′ → S′` a
`G′`-torsor and `𝒫′ → 𝒫` an equivariant map over `S′ → S`. Prove, for a representation `V` of `G`:

- `𝒫′ ×^{G′} V` is canonically the pullback of `𝒫 ×^G V` to `S′`, compatibly with composition and with
  the tensor structure.
- *Base change:* `G′ = G`. *Inflation:* `G′ → G` a quotient. *Restriction:* if `X = 𝒫/H` is a scheme
  with projection `f`, then `f^*(𝒫 ×^G V) ≅ 𝒫 ×^H V` on `X`.
- *Filtrations.* Let `𝒫_Q` be a `Q`-torsor with `𝒫_Q ×^Q G ≅ 𝒫`, that is, a reduction of `𝒫` to a
  subgroup `Q`. Let `V` be a representation of `G` with a filtration by `Q`-subrepresentations `F^nV`
  such that the `V/F^nV` are flat over `R`. Then the `𝒫_Q ×^Q F^nV` filter `𝒫 ×^G V`, with graded
  pieces `𝒫_Q ×^Q gr^nV`. If a normal subgroup `U ⊆ Q` acts trivially on `gr^nV`, these are associated
  to the `Q/U`-torsor induced by `𝒫_Q`.

*Source:* Jantzen (1985), I.5.16(1), for homogeneous spaces.

*Needs:* §2.1; AutomorphicBundles §0.4; SchemeAndStackFoundations §§1.15–1.16.

**Checks.**

- A filtration of the representation alone does not filter the bundle. For `G = GL₂` and `S` a curve, a
  line subbundle of `𝒫 ×^G R²` is a section of `𝒫/Q → S`, which is extra data.
- `G = 𝔾_m` and `𝒫` the frame torsor of a line bundle `𝓜`, with `𝒫 ×^G χ = 𝓜` for the weight-one
  character `χ`. Pulling back to `S′` gives the frame torsor and the line bundle of the pullback.

### 2.3 Homogeneous bundles and linearizations

Let `H ⊆ G` be a closed subgroup with `G` and `H` flat over `R` and `G/H` a scheme. Prove:

- For a representation `V` of `H`, the module `𝓔(V) = G ×^H V` on `G/H` has a canonical
  `G`-linearization, functorial and compatible with tensor products. Its fibre at the base point is
  `V` with its action of `H`.
- `V ↦ 𝓔(V)` is an equivalence from representations of `H` to `G`-linearized quasi-coherent modules on
  `G/H`. The inverse is the fibre at the base point.

*Route.* By fpqc descent along `G → G/H`, a linearized module on `G/H` is a module on `G` with
commuting equivariance for `G` and `H`. Descent along `G → Spec R` for the free action of `G` leaves
an `R`-module with an action of `H`.

For representations of rank one, `H = B⁻` or `Q` and `R` a field, this is SchubertGeometry §3.1, which
also determines when two linearizations have the same underlying line bundle.

*Needs:* §2.2; AutomorphicBundles §0.5; SchemeAndStackFoundations §1.1; Tau Ceti
`TauCeti.SchemeAction.LinearizedModules`.

**Checks.**

- `H = 1`: `G`-linearized modules on `G` are `R`-modules.
- `H = G`: `𝓔(V) = V` on `Spec R`, with its action.
- `SL₂/B⁻` and the fundamental weight: `𝒪(1)`. Replacing `V` by `V^∨` gives `𝒪(−1)`.

### 2.4 Direct images in degree zero

Let `G` and a closed subgroup `H` be flat over `R`, let `S` be flat over `R`, and suppose that
`X = 𝒫/H` is a scheme, with projections `j : 𝒫 → X` and `f : X → S`. Prove, for every representation
`V` of `H`:

- *Cofree modules.* For an `R`-module `M`, `𝒫 ×^H (M ⊗ O(H)) ≅ j_*(𝒪_𝒫 ⊗ M)`.
- The map `f^*(𝒫 ×^G ind_H^G V) ≅ 𝒫 ×^H ind_H^G V → 𝒫 ×^H V`, given by evaluation, has as adjoint an
  isomorphism `𝒫 ×^G ind_H^G V ≅ f_*(𝒫 ×^H V)`, natural in `V` and in `(𝒫, S)`.
- For `𝒫 = G` and `S = Spec R`: `Γ(G/H, 𝓔(V)) ≅ ind_H^G V`.

*Route.* The map is defined for all `V`. For `V` cofree both sides are `(fj)_*(𝒪_𝒫 ⊗ M)`. Every `V`
is the kernel of a map between cofree modules, and both sides are left exact by §2.1.

*Source:* Jantzen (1985), I.5.10(3) and I.5.12(2)–(3), for the projections `G/H → G/H′` and
`G/H → Spec R`. For a torsor on a scheme over an algebraically closed field, with `G` reductive and
`H` parabolic: Alexandre, Proposition 5.10. The form given here, for any torsor over a flat base, is
derived for this roadmap from these two cases. No source states it.

*Needs:* §§2.1–2.2; ReductiveGroups §1.1.

**Checks.**

- `H = G`: the identity. `H = 1`: `f_*𝒪_𝒫 ≅ 𝒫 ×^G O(G)`.
- `SL₂/B⁻`: `Γ(ℙ¹, 𝒪(n)) ≅ ind_{B⁻}^{SL₂}(n)`, of rank `n + 1` for `n ≥ 0` and zero for `n < 0`.

### 2.5 Direct images in all degrees

With the hypotheses of §2.4, prove:

- `R^i f_*(𝒫 ×^H V) ≅ 𝒫 ×^G (R^i ind_H^G V)` for all `i ≥ 0`, naturally in `V`, in `(𝒫, S)` and for the
  connecting maps of short exact sequences.
- For a bounded below complex `V^•` of representations,
  `Rf_*(𝒫 ×^H V^•) ≅ 𝒫 ×^G (R ind_H^G V^•)`.
- `H^i(G/H, 𝓔(V)) ≅ R^i ind_H^G V`. The action of `G` on the left side given by the linearization of
  §2.3 is the action on the right side.
- For closed subgroups `H ⊆ H′ ⊆ G`, flat and with scheme quotients, the direct images along
  `G/H → G/H′` of `𝓔(V)` are the homogeneous bundles `𝓔(R^i ind_H^{H′} V)`, as `G`-linearized
  modules.

*Route.* The two associated-module functors are exact. An injective representation of `H` is a direct
summand of a cofree one, whose sheaf is `j_*` of a quasi-coherent module. Since `j` and `fj` are
affine, this sheaf is acyclic for `f_*`. Both sides are therefore derived functors of the functor in
§2.4. No finiteness of `V` and no quasi-compactness of `f` is used.

*Source:* Jantzen (1985), I.5.13 and the last paragraph of I.5.14, which cites Andersen (1979), §1.2,
for homogeneous spaces. The general form is derived for this roadmap by the same argument. No source
states it.

*Needs:* §§2.1–2.4; ReductiveGroups §1.1; Tau Ceti
`TauCeti.ComoduleCat.retractCofreeOfInjective`,
`CategoryTheory.Functor.rightDerivedPrecompIsoOfAdapted`,
`AlgebraicGeometry.Scheme.Hom.isZero_higherDirectImage_succ_of_isAffineHom`.

**Checks.**

- `H` with `G/H` affine: `R^i ind_H^G = 0` for `i > 0`.
- `SL₂/B⁻`, `V` the character `−2`: `R¹ind V = R`, the trivial representation.

### 2.6 Bases that are not flat

Suppose instead that `G/H` is quasi-compact and separated, that `V` is flat over `R`, and that
`R^j ind_H^G V` is flat over `R` for all `j > i`. Prove that
`R^i f_*(𝒫 ×^H V) ≅ 𝒫 ×^G (R^i ind_H^G V)` for every `R`-scheme `S` for which `𝒫/H` is a scheme. In
particular this holds in all degrees if every `R^j ind_H^G V` is flat over `R`.

*Route.* On a flat cover that trivializes `𝒫`, `f` is the base change of `G/H → Spec R`. A finite
Čech complex of flat `R`-modules computes the cohomology, and its base change is governed by the
flatness of its higher cohomology. The isomorphism then descends.

*Needs:* §§2.1–2.5; SchemeAndStackFoundations §§1.1 and 2.6.

**Checks.**

- *Flatness is needed, already in degree zero.* Let `R = ℤ`, `G = SL₂`, `H = B⁻`, `S = Spec 𝔽_p` and
  `𝒫` trivial. Let `0 → χ → V → ℤ → 0` be the extension with `𝓔(χ) = 𝒪(−2)` and class
  `p ∈ Ext¹(ℤ, χ) = ℤ`. Then `ind V = 0` and `R¹ind V = ℤ/p`, while over `𝔽_p` the extension splits
  and `H⁰ = 𝔽_p`.
- `V = χ`: `R¹ind χ = ℤ` is free and the statement holds over every scheme.

## Layer 3: Flag bundles of a torsor

`G` is split reductive over `ℤ`, `S` is any scheme and `𝒫 → S` is a `G`-torsor.

### 3.1 The flag bundles

For a parabolic `Q ⊇ B⁻` let `H = Aut_G(𝒫)`, the form of `G` over `S` obtained by twisting `G` with
`𝒫` through conjugation. It is a reductive group scheme, and étale-locally on `S` it is `G`. Twisting
by inner automorphisms preserves types, so the type `t` of `Q` is a type of parabolic subgroups of
`H`. Prove:

- *Identification.* A section of `𝒫/Q` over `T → S` is a reduction `𝒫_Q ⊆ 𝒫_T` of `𝒫_T` to `Q`. The
  rule `𝒫_Q ↦ Aut_Q(𝒫_Q) ⊆ H_T` is an isomorphism from `𝒫/Q` to SchubertGeometry's scheme `Par_t(H)`,
  compatible with base change on `S`. For `𝒫 = G` it is the map `gQ ↦ gQg^{-1}` of that roadmap.
- So `𝒫/Q` is a scheme, smooth and proper over `S`, and the dual of its relative canonical bundle is
  relatively ample. These are properties of `Par_t(H)`. The relative dimension is the number of
  positive roots that are not roots of `L`.
- For `Q ⊆ Q′` the projection `𝒫/Q → 𝒫/Q′` becomes, after pullback along the flat cover
  `𝒫 → 𝒫/Q′`, the projection `𝒫 × Q′/Q → 𝒫`.
- `𝓛(λ + μ) ≅ 𝓛(λ) ⊗ 𝓛(μ)` on `h : 𝒫/B⁻ → S`. If `λ` extends to a character of `G`, then `𝓛(λ)` is
  pulled back from `S`.
- `ω_h ≅ 𝓛(−2ρ)`, where `2ρ ∈ X` is the sum of the positive roots.

*Route.* `G` and `Q` are smooth, so `𝒫` is trivial on an étale cover of `S` and `𝒫/Q` is a quotient of
étale sheaves. Both sides of the first statement are étale sheaves, and for trivial `𝒫` it is
SchubertGeometry's isomorphism `G/Q ≅ Par_t(G)`. The tangent bundle of `𝒫/Q` is
`𝒫 ×^Q (Lie G/Lie Q)`, which gives the last statement and the comparison of ample bundles.

*Needs:* §§2.2–2.3; SchubertGeometry §1.0; SchemeAndStackFoundations §§1.1 and 1.15–1.16.

**Checks.**

- `G = GL_n` and `𝒫` the frame torsor of a bundle `E`: `H = GL(E)`, and `𝒫/B⁻` is the complete flag
  bundle of `E`.
- `G = PGL₂` and `𝒫` the torsor of a nonsplit quaternion algebra over a field: `H` is the adjoint group
  of the algebra, and `𝒫/B⁻` is a conic with no rational point. For the Hamilton quaternions it is the
  conic of SchubertGeometry §1.0.
- `G` a torus: `𝒫/B⁻ = S`.

### 3.2 The rank-one projections

For `α ∈ Δ` let `p_α : 𝒫/B⁻ → 𝒫/P_α`. Prove:

- `p_α` is a `ℙ¹`-fibration in the sense of §1.1, and `𝓛(λ)` has fibre degree `⟨λ, α^∨⟩`.
- `ω_{p_α} ≅ 𝓛(−α)`. For `𝒫 = G` this respects the `G`-linearizations.
- `𝓛(λ) ⊗ ω_{p_α}^{d+1} ≅ 𝓛(s_α • λ)` for `d = ⟨λ, α^∨⟩`.
- *Rank-two models.* If some `λ ∈ X` has `⟨λ, α^∨⟩` odd, that is if `α^∨ ∉ 2X^∨` for the cocharacter
  lattice `X^∨`, then `p_α` is the projective bundle of a rank-two bundle on `𝒫/P_α`, for every `𝒫`.
  For `𝒫 = G` such a bundle with a compatible `G`-linearization exists only in this case.

*Route.* By §3.1 the first statement reduces to `P_α/B⁻ ≅ ℙ¹` with the degrees of the line bundles,
which is the rank-one input from SchubertGeometry. The cotangent space of `P_α/B⁻` at the base point
has weight `−α`. The last item is §1.1.

*Needs:* §§1.1, 2.2–2.3 and 3.1; SchubertGeometry §§1.0, 2.1 and 3.1.

**Checks.**

- `SL₂`: `α = 2` and `ω = 𝒪(−2)`. With `ω = 𝓛(α)` the degree would be `+2`.
- `PGL₂`, and `SO_{2n+1}` with `α` the short simple root: `α^∨ ∈ 2X^∨`. For `PGL₂` over a field, `ℙ¹` is
  the projective bundle of a two-dimensional space, but `PGL₂` does not act on that space.
- `SO₅` and `Sp₄`: the coroot of the short simple root of `SO₅` is twice a cocharacter. The coroot of
  the long simple root of `Sp₄` is not.

## Layer 4: Bott's theorem for line bundles

### 4.1 Weights

For `λ ∈ X` call `λ` *singular* if `⟨λ + ρ, β^∨⟩ = 0` for some root `β`, and *regular* otherwise. Put

    D(λ) = ∏_β ∏_{i=0}^{n_β − 1} binom(n_β − 1, i),    n_β = |⟨λ + ρ, β^∨⟩|,

over the positive roots with `n_β ≥ 1`. Call `λ` *admissible* on `S` if `D(λ)` is invertible on `S`.
Prove:

- `λ` is admissible if `(m − 1)!` is invertible on `S`, where `m = max_β n_β`. Over a field of
  characteristic `p` it is admissible if and only if every `n_β` is `0` or `c p^k` with `1 ≤ c < p`.
- The set of the `n_β` is unchanged under the dot action. So admissibility is too.
- If `λ` is regular there is a unique `w` with `w • λ` dominant, and `ℓ(w)` is the number of positive
  roots `β` with `⟨λ + ρ, β^∨⟩ < 0`. If `⟨λ, α^∨⟩ ≤ −2`, then `s_α • λ` has the same dominant weight
  and length one less.
- If `λ` is singular, a chain of such steps ends at a weight with `⟨·, α^∨⟩ = −1` for a simple `α`.
- For dominant `μ`, `ℓ = N` for the weight `w₀ • μ`.

*Needs:* Tau Ceti `TauCeti.dotAction`, `TauCeti.dotAction_eq_self_iff`; ReductiveGroups §7.2.

**Checks.**

- `PGL₂` with root `α`: `ρ = α/2` is not in `X = ℤα`, and `s_α • 0 = −α` is.
- `Sp₄`, weights `(a, b)` with `ρ = (2, 1)`: the numbers `n_β` are the absolute values of `a − b + 1`,
  `a + b + 3`, `a + 2` and `b + 1`.
- `SL₂`, `λ = 3`, `p = 2`: `n = 4` and `λ` is admissible, although `3! = 0`.

### 4.2 The shift

Let `h : 𝒫/B⁻ → S` be the full flag bundle, `S` any scheme, `α ∈ Δ` and `d = ⟨λ, α^∨⟩`. Prove:

- If `d = −1`, all `R^q h_*𝓛(λ)` vanish.
- If `d ≥ 0` and the `binom(d, i)` are invertible on `S`, there are natural isomorphisms
  `R^{q+1}h_*𝓛(s_α • λ) ≅ R^q h_*𝓛(λ)` for `q ≥ 0`, and `h_*𝓛(s_α • λ) = 0`.
- If `λ` is singular and admissible on `S`, all `R^q h_*𝓛(λ)` vanish.
- If `λ` is regular and admissible on `S`, with `μ = w • λ` dominant, then
  `R^q h_*𝓛(λ) ≅ R^{q−ℓ(w)}h_*𝓛(μ)` for `q ≥ ℓ(w)`, and the left side vanishes for `q < ℓ(w)`.

The isomorphisms depend on the chosen reduced word. No independence is claimed.

*Needs:* §§1.5, 3.2 and 4.1.

**Checks.**

- `SL₂`, `λ = 2`, `S = Spec ℤ`: `θ` maps `H¹(𝒪(−4)) → H⁰(𝒪(2))` with cokernel `ℤ/2`.
- `λ = −2ρ`: `μ = 0` and `ℓ(w) = N`.

### 4.3 Dominant vanishing and Bott's theorem

Let `λ` be admissible on `S`. Prove:

- If `μ` is dominant and admissible on `S`, then `R^q h_*𝓛(μ) = 0` for `q > 0`, and
  `h_*𝓛(μ) ≅ 𝒫 ×^G ∇(μ)` with `∇(μ) = ind_{B⁻}^G μ`, over `ℤ[1/D(μ)]`, free of finite rank. Its
  formation commutes with every base change.
- *Bott.* If `λ` is singular, `R^q h_*𝓛(λ) = 0` for all `q`. If `λ` is regular and `μ = w • λ` is
  dominant, then `R^q h_*𝓛(λ) = 0` for `q ≠ ℓ(w)` and `R^{ℓ(w)}h_*𝓛(λ) ≅ 𝒫 ×^G ∇(μ)`.
- The same holds with `𝓛(λ) ⊗ h^*M` for `M` locally free of finite rank on `S`, with `M` as a factor.

*Route.* Work first over `R = ℤ[1/D(μ)]` with `𝒫 = G`. By §4.2,
`H^q(G/B⁻, 𝓛(μ)) ≅ H^{q+N}(G/B⁻, 𝓛(w₀ • μ))`, which vanishes for `q > 0` because the fibres of `G/B⁻`
have dimension `N`. The group in degree zero is a finite `R`-module without torsion, so it is free,
`R` being a localization of `ℤ`. Now §2.6 applies to every `S` and `𝒫`. No ampleness and no positivity
argument is used.

*Source:* Lurie, after Demazure (1976), over `ℂ`, and Weyman, §§4.1–4.3, in characteristic zero.

*Needs:* §§2.4–2.6 and 4.1–4.2; SchemeAndStackFoundations §2.6; ReductiveGroups §10B.

**Checks.**

- `μ = 0`: `n_β` is the height of `β^∨`. The statement gives `h_*𝒪 = 𝒪_S`, and it is proved here only
  where `D(0)` is invertible, although it is true over every `S`.
- `GL_n` and `λ = (λ_1, …, λ_n)`: `n_β` is `|(λ + ρ)_i − (λ + ρ)_j|`, and `w` sorts `λ + ρ`.

### 4.4 The theorem over a field

Let `k` be a field of characteristic zero, `G` split over `k` and `𝒫 = G`. Prove:

- `H^q(G/B⁻, 𝓛(λ))` vanishes for all `q` if `λ` is singular. If `λ` is regular it is the irreducible
  representation `∇(w • λ)` for `q = ℓ(w)`, and zero otherwise. These are isomorphisms of
  representations.
- `R^q ind_{B⁻}^G λ` is given by the same rule.
- The isomorphisms given by two reduced words differ by a scalar in `k^×`.

*Needs:* §§2.5 and 4.3; ReductiveGroups §§6.2 and 10B.

**Checks.**

- `SL₂`, `λ = −3`: `H¹(𝒪(−3))` is the standard representation.
- `PGL₂`, `λ = −2α`: `H¹(𝒪(−4))` is the adjoint representation. The proof uses no cover of `PGL₂`.

### 4.5 Dominant weights over every base

Here no binomial coefficient is assumed to be invertible. Prove:

- *Dominant weights.* `R^q h_*𝓛(μ) = 0` for `q > 0` and `h_*𝓛(μ) ≅ 𝒫 ×^G ∇_ℤ(μ)`, for every
  dominant `μ`, every `S` and every `𝒫`. Here `∇_ℤ(μ) = ind_{B⁻}^G μ` over `ℤ`, which is free of finite
  rank. The isomorphism commutes with every base change.
- *Duality.* For `d = ⟨λ, α^∨⟩ ≥ 0`, `R¹p_{α*}𝓛(−λ − α) ≅ (p_{α*}𝓛(λ))^∨` over every `S`.

*Route.* The vanishing on `G/B⁻` over every field is Kempf's theorem, which SchubertGeometry proves. It
makes the cohomology over `ℤ` free, and §2.6 carries it to every `S`. The second statement is §1.3.

*Source:* Snowden and Wiles, §3.1, for split `G` over a connected locally Noetherian base with `𝒫 = G`.

*Needs:* §§1.3, 2.6 and 3.2; SchubertGeometry §§5.5–5.6; ReductiveGroups §10B.

**Checks.**

- `μ = 0`: `h_*𝒪 = 𝒪_S` over every `S`.
- *Bott's theorem fails.* Let `G = SL₃` and let `λ` have `⟨λ, α_1^∨⟩ = −4` and `⟨λ, α_2^∨⟩ = 2`. Then
  `λ + ρ` has values `−3, 3, 0` on the positive coroots, so `λ` is singular. In characteristic `2`,
  `H¹` and `H²` of `𝓛(λ)` are one-dimensional. Indeed `𝓛(λ)` has as its only direct image on `ℙ²` the
  bundle `(Sym²𝒬)^∨(1)` in degree `1`, for `0 → 𝒪(−1) → 𝒪³ → 𝒬 → 0`. This bundle has
  `h⁰ = h¹ = 1` and `h² = 0` in characteristic `2`, and no cohomology in characteristics `0`, `3`
  and `5`. The values `n_β = 3` give `binom(2, 1) = 2`.
- Admissibility is sufficient and not necessary. For `Sp₄` see the third worked example.

## Layer 5: Parabolic quotients and bundles of higher rank

`Q ⊇ B⁻` is a parabolic subgroup with Levi quotient `L = Q/U` and simple roots `J`. Write
`f : 𝒫/Q → S` and `p : 𝒫/B⁻ → 𝒫/Q`.

### 5.1 The Levi torsor

Prove:

- `𝒫 → 𝒫/Q` is a `Q`-torsor. It induces an `L`-torsor `𝒫_L` on `𝒫/Q`, and `𝒫/B⁻` is the full flag
  bundle `𝒫_L/B_L⁻` with `B_L⁻ = B⁻/U`. The line bundles `𝓛(λ)` agree.
- For `β` a root of `L`, `⟨ρ, β^∨⟩` is the same for `G` and for `L`. So if `λ` is admissible for `G` it
  is admissible for `L`.
- Let `λ` be dominant for `L` and put `V_Q(λ) = ind_{B⁻}^Q λ`. This is `∇_L(λ)` inflated to `Q`. If `λ`
  is admissible on `S`, then `p_*𝓛(λ) ≅ 𝓔(V_Q(λ))` and `R^q p_*𝓛(λ) = 0` for `q > 0`.

*Needs:* §§2.2, 2.4–2.6, 3.1 and 4.3; ReductiveGroups §7.3; SchemeAndStackFoundations §1.16.

**Checks.**

- `Q = B⁻`: `L = T` and `p` is the identity. `Q = G`: this is the dominant case of §4.3.
- `Q = P_α`: `V_Q(λ)` has rank `⟨λ, α^∨⟩ + 1`.

### 5.2 Bott's theorem on `𝒫/Q`

Let `λ` be dominant for `L` and admissible on `S`. Prove:

- `R^q f_*𝓔(V_Q(λ)) ≅ R^q h_*𝓛(λ)` for all `q`.
- So these vanish for all `q` if `λ` is singular. Otherwise they vanish for `q ≠ ℓ(w)`, and
  `R^{ℓ(w)}f_*𝓔(V_Q(λ)) ≅ 𝒫 ×^G ∇(w • λ)`.
- Over a field of characteristic zero, the `V_Q(λ)` are the irreducible representations of `Q`, and for
  `𝒫 = G` the isomorphisms are `G`-equivariant. For `S` over `ℚ` the statement holds for every torsor.
- *Dominant weights.* If `λ` is dominant for `G`, then with no condition on `S`,
  `R^q f_*𝓔(V_Q(λ)) = 0` for `q > 0` and `f_*𝓔(V_Q(λ)) ≅ 𝒫 ×^G ∇_ℤ(λ)`, with `V_Q(λ)` over `ℤ`.
- `ω_f ≅ 𝓔(χ)` for the character `χ` of `Q` that is minus the sum of the positive roots outside `L`.

*Route.* By §5.1 the Leray comparison for `h = f ∘ p` has one nonzero row. Every element `w` that
occurs has minimal length in its coset, since `λ` is dominant for `L`. For dominant `λ` apply §4.5
twice, to `𝒫` and to the `L`-torsor `𝒫_L` on `𝒫/Q`.

*Needs:* §§1.5, 4.3–4.5 and 5.1; ReductiveGroups §§6.2 and 10B.

**Checks.**

- `ℙ² = GL₃/Q` and `Ω(1)`: singular, no cohomology.
- `λ` a character of `Q`: `V_Q(λ)` is a line and the statement is Bott's theorem for a line bundle on
  `G/Q`.

### 5.3 General representations and complexes

Let `k` be a field of characteristic zero, `G` split over `k`, `S` a `k`-scheme, `𝒫 → S` a `G`-torsor
and `V` a finite-dimensional representation of `Q`. Prove:

- `V` has a filtration by subrepresentations with `U` acting trivially on the graded pieces, which are
  sums of irreducible representations `V_Q(λ)`. It induces a filtration of `𝓔(V)` by subbundles.
- If every constituent `λ` of `V` is singular, then `Rf_*𝓔(V) = 0`. If `R^q f_*` vanishes on every
  constituent, it vanishes on `𝓔(V)`.
- `∑_q (−1)^q [R^q ind_Q^G V] = ∑_λ ±[∇(w_λ • λ)]` in the representation ring of `G`, over the regular
  constituents, with the sign `(−1)^{ℓ(w_λ)}`.
- For a bounded complex `V^•` of representations, `Rf_*𝓔(V^•) ≅ 𝒫 ×^G (R ind_Q^G V^•)`, with the
  hypercohomology spectral sequence of its terms.
- *Morphisms.* For finite-dimensional `V` and `W`,
  `Ext^q(𝓔(V), 𝓔(W)) ≅ H^q(G/Q, 𝓔(V^∨ ⊗ W)) ≅ R^q ind_Q^G(V^∨ ⊗ W)`.

The weights alone do not determine the cohomology of `𝓔(V)`, because the connecting maps depend on the
extension.

*Needs:* §§2.2, 2.5 and 5.2; ReductiveGroups §§6.2 and 7.3.

**Checks.**

- *Connecting maps matter.* On `ℙ¹ = SL₂/B⁻` let `V` be the standard representation tensored with the
  character `−1`. Its constituents are `0` and `−2`, with `H⁰(𝒪) = k` and `H¹(𝒪(−2)) = k`. But
  `𝓔(V) = 𝒪(−1)²` has no cohomology. The split representation with these constituents has both.
- `V` the restriction of a representation of `G`: `𝓔(V)` is trivial and `H^q = V ⊗ H^q(𝒪)`, which is `V`
  in degree zero.

## Layer 6: Comparisons

### 6.1 The complex theorem

For `G` over `ℂ` prove that the isomorphisms of §4.2, under the correspondence of `L_μ` on `G/B⁺`
with `𝓛(−w₀μ)`, are isomorphisms of the kind asked for in LieGroups §8.6, and that the
representation in §4.4 is the one in LieGroups §8.7. The action of `G` on `H^q` there is defined by the
linearization, and §2.5 identifies it with the action on `R^q ind`. Two choices of isomorphism differ
by a nonzero scalar.

*Needs:* §§2.5 and 4.2–4.4; LieGroups §§8.3–8.4.

**Checks.**

- `SL₂`, `μ = −3`: both sides are `L(1)` in degree `1`, and `L(1)^* ≅ L(1)`.
- `GL₃`, `μ = (1, 0, 0)`: `−w₀μ = (0, 0, −1)` and both sides are the dual of the standard
  representation.

### 6.2 Vector bundles with structure

Let `E` be a bundle on `S` of one of the following kinds:

- a bundle of rank `n`, with `G = GL_n`;
- a bundle of rank `2m` with a nondegenerate alternating form, with `G = Sp_{2m}`;
- a bundle of rank `2m + 1` with an ordinary quadratic form and an *orientation*, with `G = SO_{2m+1}`.
  An orientation is an isomorphism `det E ≅ 𝒪_S` that fppf-locally is the determinant of an isometry
  with the split form.

Let `𝒫` be its frame torsor, the isomorphisms from the split model that respect the structure. Prove:

- `𝒫` is a `G`-torsor, and `𝓔(V) ≅ E` for the standard representation `V`.
- For `GL_n`, `𝒫/B⁻` is the bundle of complete flags `0 = F_0 ⊂ F_1 ⊂ … ⊂ F_n = E`, and
  `F_i/F_{i−1} ≅ 𝓛(ε_{n+1−i})`. For the other two groups it is the bundle of complete isotropic flags
  `F_1 ⊂ … ⊂ F_m`, and `F_i/F_{i−1} ≅ 𝓛(−ε_i)`.
- So every `𝓛(λ)` is a product of powers of these line bundles. The `𝒫/Q` are the bundles of partial
  flags and of partial isotropic flags, and the subbundles `F_i` are the `𝓔` of the steps of the
  filtration of `V` by `Q`.

Without an orientation the isometries form a torsor under `O_{2m+1} = μ₂ × SO_{2m+1}`. Its projection to
`SO_{2m+1}` is a torsor with the same isotropic flag bundles, but its standard bundle is `E ⊗ N` for a
line bundle `N` with `N² ≅ 𝒪_S`.

*Needs:* §§2.2 and 3.1; SchubertGeometry §§1.1 and 1.6; LefschetzPencilsAndVanishingCycles §2.1.

**Checks.**

- `n = 2`: `𝒫/B⁻ = ℙ(E)`, `𝓛(1, 0) = 𝒪(1)` is the quotient `F_2/F_1`, and `h_*𝓛(1, 0) = E`.
- `Sp₄` and `Q` the stabilizer of a Lagrangian subspace: a bundle of three-dimensional quadrics.
- `SO₃`: `F_1` is an isotropic line, `𝒫/B⁻` is the conic `q = 0` in the bundle of lines of `E`, and
  `F_1 ≅ 𝓛(−ε_1)` has degree `−2` on its fibres.

## Layer 7: Representations of small norm

`k` is a field of characteristic `p > 0` and `G` is split over `k`. In characteristic `p` the modules
`∇(λ)` need not be simple, and representations need not be sums of simple ones. This layer deduces from
Bott's theorem that neither happens for representations whose weights are small compared with `p`.

### 7.1 Simple induced modules

Let `λ` be a dominant weight. Prove:

- `H^N(G/B⁻, 𝓛(w₀ • λ)) ≅ Δ(λ)` as representations, with no condition on `λ`.
- If `λ` is admissible over `k`, then `Δ(λ) ≅ ∇(λ)`, and this representation is absolutely simple.

*Route.* By §3.1, `𝓛(w₀ • λ)^∨ ⊗ ω_h ≅ 𝓛(−w₀λ)`. So the cup product pairs `H^N(G/B⁻, 𝓛(w₀ • λ))` with
`∇(−w₀λ)`, with values in the line `H^N(G/B⁻, ω_h)`, and it is perfect by Serre duality. `G` acts on this
line by a character. The line and its action come from `ℤ`, and over `ℚ` the action is trivial by §4.4, so
it is trivial. This gives the first statement, since `Δ(λ) = ∇(−w₀λ)^*`. For admissible `λ`, §4.3 with
§2.5 gives `H^N(G/B⁻, 𝓛(w₀ • λ)) ≅ ∇(λ)`. Now `Δ(λ)` has simple head `L(λ)`, `∇(λ)` has simple socle
`L(λ)`, and `L(λ)` occurs once in each. If the two are isomorphic they are both `L(λ)`.

*Source:* H. H. Andersen's survey, §4, for the first statement.

*Needs:* §§2.5, 3.1 and 4.1–4.4; SchemeAndStackFoundations §§2.6 and 2.20; ReductiveGroups §10B.

**Checks.**

- `SL₂`: `∇(n)` is simple if `n + 1 = c p^k` with `1 ≤ c < p`. For `n < p` this is the symmetric power
  `Sym^n` of the standard representation. For `n = p^k − 1` it is a Steinberg module.
- `SL₂` and `n = p`: `n + 1` is not of this form. `∇(p)` is the space of binary forms of degree `p`,
  and `x^p`, `y^p` span a proper subrepresentation.
- `GL_n` and `λ = ε_1`: the standard representation is simple for every `p`, although `λ` is admissible
  only for `p ≥ n`. So the condition is sufficient and not necessary.

### 7.2 Complete reducibility

Prove:

- If `λ` and `μ` are dominant and admissible over `k`, every extension of `∇(λ)` by `∇(μ)` splits.
- Let `V` be a finite-dimensional representation of `G` all of whose dominant weights are admissible
  over `k`. Then `V` is a direct sum of modules `∇(ν)`, absolutely simple, with `ν` among its dominant
  weights. The multiplicities are determined by the character of `V`.
- The hypothesis holds if `⟨ν + ρ, β^∨⟩ ≤ p` for every dominant weight `ν` of `V` and every positive
  root `β`. Let the *norm* `‖V‖` be the largest `|⟨ν, β^∨⟩|` for `ν` a weight of `V` and `β` a root, and
  let `h` be the largest Coxeter number of a component of `Φ`. Then `p ≥ ‖V‖ + h − 1` is enough.
- These `V` form a full subcategory of the representations of `G` that is closed under subobjects,
  quotients and extensions, and every object of it is semisimple.

*Route.* Let `0 → ∇(μ) → E → ∇(λ) → 0` be exact. If `μ` is not greater than `λ`, then `λ` is a maximal
weight of `E`, so `B⁺` acts through `λ` on a lift to `E` of a highest weight vector. This gives a map
`Δ(λ) → E` with nonzero composite to `∇(λ)`. By §7.1 the composite is an isomorphism. If `μ` is greater
than `λ`, dualize. The simple constituents of `V` are the `L(ν)` with `ν` a dominant weight of `V`, and
`L(ν) = ∇(ν)` by §7.1. For a positive root `β`, `⟨ρ, β^∨⟩` is the height of `β^∨`, which is at most
`h − 1`.

*Source:* Snowden and Wiles, §§3.2–3.3, who take `p` large. The bound here is derived from §4.3.

*Needs:* §§4.1 and 7.1; ReductiveGroups §§7.2 and 10B.

**Checks.**

- `GL_n` and `V = End(kⁿ)`, `n ≥ 2`: the hypothesis on `⟨ν + ρ, β^∨⟩` is `p ≥ n + 1`, and then `V` is the
  sum of the scalars and the simple module of trace-zero matrices. For `p = n` the scalars have trace
  zero and `V` is not semisimple. So the bound cannot be lowered to `n`.
- `SL₂`: a representation with weights at most `p − 1` is semisimple. The module `∇(p)` is not.
- `G = T` a torus: there is no root and no condition, and every representation is a sum of characters.

### 7.3 Reduction modulo `p`

Let `𝒪` be a discrete valuation ring with fraction field `K` and residue field `k`, let `G` be split over
`𝒪`, and let `∇_𝒪(λ) = ∇_ℤ(λ) ⊗ 𝒪`. Prove:

- Let `V` be a finite free `𝒪`-module with an action of `G` such that `V_K` is absolutely irreducible, of
  highest weight `λ`. Suppose that `⟨ν + ρ, β^∨⟩ ≤ p` for every dominant weight `ν` of `V` and every
  positive root `β`. Then `V ≅ ∇_𝒪(λ)`, and `V ⊗ k ≅ ∇(λ)` is absolutely irreducible. Every `G`-stable
  lattice in `V_K` is a multiple of `V`.
- Let `Λ` be a finite set of dominant weights and suppose that `⟨λ + ρ, β^∨⟩ ≤ p` for all `λ ∈ Λ` and all
  positive roots `β`. Then the reductions `∇_𝒪(λ) ⊗ k`, for `λ ∈ Λ`, have the dimensions given by Weyl's
  formula, are absolutely irreducible, and are pairwise non-isomorphic.
- A representation of `G` over `k` that satisfies the bound of §7.2 lifts to a finite free `𝒪`-module
  with an action of `G`, unique up to isomorphism.

The second statement is the input that PotentialModularityAndCompatibleSystems §1.20 takes from the
representation theory of the algebraic group, with an explicit bound on `p`.

*Route.* `V`, `V_K` and `V ⊗ k` have the same weights with the same multiplicities. The characters of the
`∇(ν)` are linearly independent, so by §7.2 `V ⊗ k` is the single module `∇(λ)`. Scale an isomorphism
`V_K ≅ ∇_K(λ)` so that it maps `V` to `∇_𝒪(λ)` and is nonzero modulo the maximal ideal. The reduction is
a nonzero map of simple modules, hence an isomorphism, and Nakayama's lemma applies. A dominant weight
`ν ≤ λ` of `∇_𝒪(λ)` satisfies `⟨ν, θ^∨⟩ ≤ ⟨λ, θ^∨⟩` for the highest coroot `θ^∨` of each component, so
the bound for `λ` implies the bound for `ν`. For the third statement, a lift has as many independent highest
weight vectors of each weight as its reduction. So they reduce to a basis of those of the reduction, and
they define an isomorphism from a sum of modules `∇_𝒪(ν)` to the lift.

*Source:* Snowden and Wiles, Proposition 3.5, who take `p` large.

*Needs:* §§4.4–4.5 and 7.1–7.2; ReductiveGroups §§6.2 and 10B.

**Checks.**

- `SL₂` over `ℤ_p` and `λ = n < p`: the binary forms of degree `n` and their dual lattice, the divided
  powers, are isomorphic, since the `binom(n, i)` are units. For `n = p` they are not isomorphic, and
  both reductions are reducible.
- `SL₂` and `Λ = {0, 1, …, p − 1}`: the reductions have dimensions `1, …, p`.

## Worked examples

1. *`SL₂` over `ℤ`.* `𝓛(n) = 𝒪(n)`. The map `θ : H¹(𝒪(−n − 2)) → H⁰(𝒪(n))` is diagonal with entries
   `±binom(n, i)`. For `n = 1` it is an isomorphism. For `n = 2` its cokernel is `ℤ/2`.
2. *The Lagrangian Grassmannian `X` of `Sp₄`,* a quadric of dimension three. Let `𝒰` be the tautological
   subbundle and `𝒪(1) = det 𝒰^∨`. A weight `(a, b)` with `a ≥ b` gives
   `Sym^{a−b}(𝒰^∨) ⊗ 𝒪(b)`, and `(a, b) + ρ = (a + 2, b + 1)`. For `𝒪(−1)` and `𝒪(−2)` this is
   `(1, 0)` and `(0, −1)`, both singular. For `𝒪(−3) = ω_X` it is `(−1, −2)`, with `ℓ = 3` and
   dominant weight `0`, so `H³(ω_X) = k`. The traceless endomorphisms of `𝒰` have weight `(1, −1)`,
   with sum `(3, 0)`, singular. So `Ext^•(𝒰, 𝒰) = k` in degree `0`.
3. *Differentials on the same `X`.* `Ω_X = Sym²𝒰` has weight `(0, −2)`, with sum `(2, −1)`, `ℓ = 1` and
   dominant weight `0`. So `H¹(Ω_X) = k` and the other groups vanish. In characteristic `2` the weight
   is not admissible, since `n_β = 3` occurs, so the theorem says nothing there.
4. *`PGL₂`-torsors.* For a conic bundle `h : X → S` and `n ≥ 0`, `𝓛(nα) = ω_h^{−n}`, and
   `R¹h_*ω_h^{n+1} ≅ (h_*ω_h^{−n})^∨` over every base. If the `binom(2n, i)` are invertible this is
   isomorphic to `h_*ω_h^{−n}`.

## Downstream consumers

**PotentialModularityAndCompatibleSystems §1.20** consumes §7.3. For the finitely many highest weights that
occur there it needs integral forms whose reductions, at every sufficiently large prime `l`, have the
expected dimensions, are absolutely irreducible and are pairwise non-isomorphic. §7.3 proves this for
the algebraic group once it is split, for every `l` with `⟨λ + ρ, β^∨⟩ ≤ l` for these `λ` and all
positive roots `β`. The passage from the algebraic group to its group of `ℤ_l`-points, and the choice of
the primes, stay in that roadmap. Its §1.21, on residual irreducibility at a set of primes of density
one, uses §1.20.

ArithmeticGaloisRepresentations §7.14 defines the big subgroups of `GL_n(k)`. Snowden and Wiles,
Proposition 5.1, prove that for a reductive group `G` over a finite field `k` the image of `G(k)` is big
in an absolutely irreducible representation of `G` whose dimension and norm are small compared with the
characteristic. Their proof uses the statement of §7.2 for the algebraic group.

SchubertGeometry §3.3 can use §§1.5 and 3.2 for its relative `ℙ¹` direct images, and LieGroups
§§8.6–8.7 can use Layers 1 and 4 for the shift. AutomorphicBundles can use §§2.1–2.5 for its
coefficient functors and for homogeneous bundles on the compact dual. Exceptional collections of
homogeneous bundles on `G/Q` (Kapranov; Kuznetsov–Polishchuk) use §§5.2–5.3 for vanishing and
morphism spaces. The geometric technique for syzygies (Weyman, Chapter 5) uses §5.3 for the terms of its
complexes.

## Scope and ownership

This roadmap owns `ℙ¹`-fibrations with their trace, duality and reflection; exactness, change of group
and direct images for the associated-module functor; and Bott's theorem for the flag bundles of a torsor
under a split reductive group. It also owns the criterion for complete reducibility of §7.2 and the
reduction theorem of §7.3.

It does not construct the associated-module functor, its tensor structure or its rank, which are
AutomorphicBundles §0.4. The quotients `G/Q`, the minimal parabolics, the isomorphism
`P_α/B⁻ ≅ ℙ¹`, the ampleness of `𝓛(λ)`, the Demazure operators, and the vanishing theorems in
characteristic `p` are SchubertGeometry's. Induction, `∇(λ)`, `Δ(λ)`, parabolic subgroups and complete
reducibility in characteristic zero are ReductiveGroups'. The formula for a projective bundle of any rank is
SchemeKTheoryOperations §5.3. The theorem on the complex flag manifold, with its analytic side, the
residue pairing, the weights of the torus on the fibres and the reflection as a map of `G`-equivariant
sheaves over `ℂ`, stays a target of LieGroups §§8.5–8.7; §6.1 is a comparison. Isotropic flag bundles
and their tautological bundles are SchubertGeometry §1.6. That `Δ(λ)` and `∇(λ)` are simple for `λ` in the
closed lowest alcove is also the case `q = 1` of QuantumGroupsAtRootsOfUnity §7.3, proved there by linkage.
§7.1 uses Bott's theorem instead and covers all admissible weights.

Not targets: Schur functors and the identification of `∇(μ)` with them; the cohomology of `𝓛(λ)` for
weights that are not admissible; torsors under groups that are not split, except through a torsor of the
split form, so that outer forms are excluded; Kostant's theorem and the Lie algebra cohomology of `U`;
the generation of derived categories; the linkage principle; representations of the finite groups `G(k)`,
big images and compatible systems of Galois representations, which belong to the two roadmaps on Galois
representations named under Downstream consumers.

## Exact supplier contracts

### From Mathlib

Injective resolutions, right derived functors, group objects and their actions, and binomial
coefficients.

### From Tau Ceti

- `AlgebraicGeometry.Scheme.Hom.higherDirectImage` with flat base change
  `CategoryTheory.IsPullback.isIso_higherDirectImageBaseChange_app`, the projection formula
  `higherDirectImageTensorLeftIso`, vanishing for affine morphisms and the acyclic Leray comparison.
- Fpqc descent: `Scheme.Modules.Hom.ext_of_fpqc`, `Scheme.Modules.Hom.isIso_of_fpqc`,
  `isFiniteLocallyFree_of_mem_fpqcTopology`.
- Comodules: `TauCeti.ComoduleCat` with `inducedFunctor`, `inducedAdjunction`, enough injectives for
  flat coalgebras and `retractCofreeOfInjective`.
- Torsors: `GrothendieckTopology.IsTorsor` for a group object, and `CommHopfAlgCat.fppfHomogeneousQuotient`.
- Effective Cartier divisors with canonical sections and conormal sheaves.
- `TauCeti.SchemeAction.LinearizedModules`.
- `TauCeti.dotAction` and `TauCeti.dotAction_eq_self_iff`.

### From AutomorphicBundles

§0.4, the functor `associatedCoefficient` with its pullback, tensor and rank statements, for arbitrary
comodules; §0.5, homogeneous bundles.

### From SchubertGeometry

§1.0, the scheme of parabolic subgroups of a given type, the quotients `G/Q` and their base change;
§1.1 and §1.6, flags of vector bundles and isotropic flags; §2.1, the minimal parabolic projection as a `ℙ¹`-bundle; §3.1, line bundles, their
degrees and ampleness; §§5.5–5.6, vanishing for dominant weights over every field.

### From ReductiveGroups

§1.1, induction; §6.2, complete reducibility; §§7.2–7.3, root data, parabolic subgroups and Levi
decompositions; §10B, the modules `∇(λ)` and `Δ(λ)`, their socles, heads and characters.

### From SchemeKTheoryOperations

§5.3, direct images of the twisting sheaves on a projective bundle.

### From SchemeAndStackFoundations

§1.1, descent; §§1.15–1.16, torsors and contracted products; §2.2, the Leray comparison; §2.6,
quasi-coherent cohomology and its vanishing above the fibre dimension; §2.20, Serre duality.

### From LefschetzPencilsAndVanishingCycles

§2.1, ordinary quadratic forms.

### From LieGroups

§§8.3–8.4, the complex line bundles and the action on their cohomology, for the comparison only.

## References

- T. Alexandre, [*Positivity, plethysm and hyperbolicity of Siegel varieties*](https://arxiv.org/abs/2206.05804v4),
  arXiv:2206.05804v4, Proposition 5.10, pp. 26–27.
- H. H. Andersen, *The first cohomology group of a line bundle on G/B*, Invent. Math. **51** (1979),
  287–296.
- H. H. Andersen, *The Frobenius morphism on the cohomology of homogeneous vector bundles on G/B*, Ann. of
  Math. **112** (1980), 113–121.
- H. H. Andersen, [*Filtrations of cohomology modules for Chevalley groups*](http://www.numdam.org/item?id=ASENS_1983_4_16_4_495_0),
  Ann. Sci. École Norm. Sup. (4) **16** (1983), 495–528, §§1 and 3.
- H. H. Andersen, [*Representation theory via cohomology of line bundles*](https://arxiv.org/abs/2201.01052v1),
  arXiv:2201.01052v1, §§2–4. A survey, used here for the history.
- R. Bott, *Homogeneous vector bundles*, Ann. of Math. **66** (1957), 203–248.
- B. Conrad, *Reductive group schemes*, in: Autour des schémas en groupes I, Panoramas et Synthèses
  **42–43**, Soc. Math. France, 2014, Theorem 2.3.6, §4.1 and Corollary 5.2.8.
- M. Demazure, *Une démonstration algébrique d'un théorème de Bott*, Invent. Math. **5** (1968), 349–356.
- M. Demazure, *A very simple proof of Bott's theorem*, Invent. Math. **33** (1976), 271–272.
- W. Haboush, *A short proof of the Kempf vanishing theorem*, Invent. Math. **56** (1980), 109–112.
- J. C. Jantzen, [*Representations of Algebraic Groups I*](https://archive.mpim-bonn.mpg.de/id/eprint/607/),
  preprint MPI/SFB 85-9, Bonn, 1985, §§4.5 and 5.7–5.16. The numbering differs from the second edition
  (AMS, 2003).
- M. M. Kapranov, *On the derived categories of coherent sheaves on some homogeneous spaces*, Invent.
  Math. **92** (1988), 479–508.
- G. Kempf, *Linear systems on homogeneous spaces*, Ann. of Math. **103** (1976), 557–591.
- A. Kuznetsov and A. Polishchuk, [*Exceptional collections on isotropic Grassmannians*](https://arxiv.org/abs/1110.5607v2),
  arXiv:1110.5607v2, Theorem 2.15.
- J. Lurie, *A proof of the Borel–Weil–Bott theorem*, note, Theorems 3 and 5.
- J.-P. Serre, [*Représentations linéaires et espaces homogènes kählériens des groupes de Lie compacts*](http://www.numdam.org/item?id=SB_1951-1954__2__447_0),
  Séminaire Bourbaki, exposé 100, May 1954, pp. 447–454.
- A. Snowden and A. Wiles, [*Bigness in compatible systems*](https://arxiv.org/abs/0908.1991v3),
  arXiv:0908.1991v3, §§3.1–3.3, Propositions 3.5 and 5.1.
- The Stacks Project, [Tag 01XX](https://stacks.math.columbia.edu/tag/01XX), Lemma 30.8.4.
- J. Weyman, *Cohomology of Vector Bundles and Syzygies*, Cambridge University Press, 2003, §§4.1–4.3
  and Chapter 5.
