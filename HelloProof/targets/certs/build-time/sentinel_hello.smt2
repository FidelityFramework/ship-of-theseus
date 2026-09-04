; solver scope 12
(set-logic QF_BV)
(declare-const sentinel_hello Bool)
(assert (let ((tmp (= #x00 #x00)))
        (let ((tmp_0 (= sentinel_hello tmp)))
        tmp_0)))
(assert (let ((tmp_1 (not sentinel_hello)))
        tmp_1))
(check-sat)
