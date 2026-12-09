-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Measurement.LudersCoherenceCreationOptimum

theorem wishpool_solution : wishpool_target_prop := by
  intro ρ hρ n hn
  exact D5.S3.Quantum.Measurement.LudersCoherenceCreationOptimum.result ρ hρ n hn
