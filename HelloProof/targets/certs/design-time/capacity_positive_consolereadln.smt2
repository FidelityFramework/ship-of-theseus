; capacity_positive_consolereadln: buffer consoleReadln declares a positive capacity (1024 > 0)
; origin: cpu-linux-x86_64:consoleReadln
(set-logic QF_LIA)
(declare-const capacity_positive_consolereadln Bool)
(assert (= capacity_positive_consolereadln (> 1024 0)))
(assert (not capacity_positive_consolereadln))
(check-sat)
