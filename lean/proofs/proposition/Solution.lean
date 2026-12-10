-- trureturing-ref: 127a4c4469f9961df7d842b65d95551a569210a7
import Target
import D5.S3.LinearAlgebra.Matrix.BhuniaSchurRadius

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn A
  have criterion := OmegaMath.BhuniaSchurRadius.result hn A 3 (by decide)
  exact Iff.trans criterion.1 criterion.2
