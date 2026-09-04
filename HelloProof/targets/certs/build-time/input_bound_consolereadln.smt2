; solver scope 2
(set-logic QF_LIA)
(declare-const input_bound_consolereadln Bool)
(assert (let ((tmp (<= 1024 1024)))
        (let ((tmp_0 (= input_bound_consolereadln tmp)))
        tmp_0)))
(assert (let ((tmp_1 (not input_bound_consolereadln)))
        tmp_1))
(check-sat)
