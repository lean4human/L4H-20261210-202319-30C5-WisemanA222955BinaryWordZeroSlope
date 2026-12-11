-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.LeastSquaresBinaryFit

theorem wishpool_solution : wishpool_target_prop := by
  intro n b hn _hb
  change D5.S3.Combinatorics.LeastSquaresBinaryFit.ZeroSlopeOptimal n b ↔
    D5.S3.Combinatorics.LeastSquaresBinaryFit.BalancedPositions n b
  exact D5.S3.Combinatorics.LeastSquaresBinaryFit.result n b hn
