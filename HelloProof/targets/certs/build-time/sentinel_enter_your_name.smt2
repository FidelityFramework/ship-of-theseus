; solver scope 15
(set-logic QF_BV)
(declare-const sentinel_enter_your_name Bool)
(assert (let ((tmp (= #x00 #x00)))
        (let ((tmp_0 (= sentinel_enter_your_name tmp)))
        tmp_0)))
(assert (let ((tmp_1 (not sentinel_enter_your_name)))
        tmp_1))
(check-sat)
