import Mathlib

def wishpool_target_prop : Prop :=
  let tetrahedron : Set (Fin 3 → ℝ) :=
    {x | (∀ i : Fin 3, |x i| = (1 : ℝ) / 2) ∧ 0 < x 0 * x 1 * x 2}
  let cuboctahedronCoordinates : Fin 3 → ℝ := ![0, 1, 1]
  let truncatedOctahedronCoordinates : Fin 3 → ℝ := ![0, 1, 2]
  let signedPermutations (coordinates : Fin 3 → ℝ) : Set (Fin 3 → ℝ) :=
    {x | ∃ permutation : Equiv.Perm (Fin 3), ∀ i, |x i| = coordinates (permutation i)}
  let shadow (vertices : Set (Fin 3 → ℝ)) (M : Matrix (Fin 2) (Fin 3) ℝ) :
      Set (EuclideanSpace ℝ (Fin 2)) :=
    convexHull ℝ ((fun v : Fin 3 → ℝ => WithLp.toLp 2 (Matrix.mulVec M v)) '' vertices)
  let nieuwlandNumber (vertices : Set (Fin 3 → ℝ)) : ℝ :=
    sSup {μ : ℝ | 0 < μ ∧
      ∃ innerProjection outerProjection : Matrix (Fin 2) (Fin 3) ℝ,
      ∃ translation : EuclideanSpace ℝ (Fin 2),
        innerProjection * innerProjection.transpose = 1 ∧
        outerProjection * outerProjection.transpose = 1 ∧
        ∀ x ∈ shadow vertices innerProjection,
          μ • x + translation ∈ interior (shadow vertices outerProjection)}
  let tetrahedronNumber := nieuwlandNumber tetrahedron
  let cuboctahedronNumber := nieuwlandNumber (signedPermutations cuboctahedronCoordinates)
  let truncatedOctahedronNumber :=
    nieuwlandNumber (signedPermutations truncatedOctahedronCoordinates)
  tetrahedronNumber = cuboctahedronNumber ∧ cuboctahedronNumber = truncatedOctahedronNumber
