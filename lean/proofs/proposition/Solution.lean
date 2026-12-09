-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Information.ColoringGames.BolducJenningsClassicalValue

theorem wishpool_solution : wishpool_target_prop := by
  intro n m p hm hmn hp hlo
  exact (D5.S3.Quantum.Information.ColoringGames.BolducJenningsClassicalValue.result n m p hm hmn hp hlo).1
