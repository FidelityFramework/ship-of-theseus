; solver scope 0
(set-logic QF_LIA)
(declare-const capacity_positive_consolereadln Bool)
(assert (let ((tmp (> 1024 0)))
        (let ((tmp_0 (= capacity_positive_consolereadln tmp)))
        tmp_0)))
(assert (let ((tmp_1 (not capacity_positive_consolereadln)))
        tmp_1))
(check-sat)
