; solver scope 18
(set-logic QF_BV)
(declare-const sentinel_newline Bool)
(assert (let ((tmp (= #x00 #x00)))
        (let ((tmp_0 (= sentinel_newline tmp)))
        tmp_0)))
(assert (let ((tmp_1 (not sentinel_newline)))
        tmp_1))
(check-sat)
