; solver scope 1
(set-logic QF_LIA)
(declare-const capacity_consolereadln Bool)
(assert (let ((tmp (<= 1024 4096)))
        (let ((tmp_0 (= capacity_consolereadln tmp)))
        tmp_0)))
(assert (let ((tmp_1 (not capacity_consolereadln)))
        tmp_1))
(check-sat)
