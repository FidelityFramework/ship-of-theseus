; capacity_consolereadln: buffer consoleReadln declares capacity 1024, at most the capacity 4096 of its space arena
; origin: cpu-linux-x86_64:consoleReadln
(set-logic QF_LIA)
(declare-const capacity_consolereadln Bool)
(assert (= capacity_consolereadln (<= 1024 4096)))
(assert (not capacity_consolereadln))
(check-sat)
