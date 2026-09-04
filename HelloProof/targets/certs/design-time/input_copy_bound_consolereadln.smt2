; input_copy_bound_consolereadln: for any successful read of r bytes into consoleReadln (1 <= r <= 1024), the trimmed copy of r - 1 bytes is within 1023 bytes
; origin: cpu-linux-x86_64:consoleReadln
(set-logic QF_LIA)
(declare-const input_copy_bound_consolereadln Bool)
(declare-const r Int)
(assert (>= r 1))
(assert (<= r 1024))
(assert (= input_copy_bound_consolereadln (<= (- r 1) 1023)))
(assert (not input_copy_bound_consolereadln))
(check-sat)
