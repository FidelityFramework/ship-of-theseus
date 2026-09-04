; solver scope 9
(set-logic QF_BV)
(declare-const sentinel_bang Bool)
(assert (let ((tmp (= #x00 #x00)))
        (let ((tmp_0 (= sentinel_bang tmp)))
        tmp_0)))
(assert (let ((tmp_1 (not sentinel_bang)))
        tmp_1))
(check-sat)
