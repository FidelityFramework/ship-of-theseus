; input_bound_consolereadln: the count handed to the reader of consoleReadln is its declared capacity (1024), so the reader writes at most the allocation the same declaration sizes (1024)
; origin: cpu-linux-x86_64:consoleReadln
(set-logic QF_LIA)
(declare-const input_bound_consolereadln Bool)
(assert (= input_bound_consolereadln (<= 1024 1024)))
(assert (not input_bound_consolereadln))
(check-sat)
