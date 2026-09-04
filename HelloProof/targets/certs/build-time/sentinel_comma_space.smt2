; solver scope 6
(set-logic QF_BV)
(declare-const sentinel_comma_space Bool)
(assert (let ((tmp (= #x00 #x00)))
        (let ((tmp_0 (= sentinel_comma_space tmp)))
        tmp_0)))
(assert (let ((tmp_1 (not sentinel_comma_space)))
        tmp_1))
(check-sat)
