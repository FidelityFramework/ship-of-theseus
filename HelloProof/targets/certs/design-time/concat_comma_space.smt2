; concat_comma_space: for ANY operand lengths a, b >= 0, with b = 2 (", "), the two copy windows of this concatenation ([0,a) then [a,a+b)) lie within its (a+b)-byte allocation: a symbolic theorem over all runs, not a constant check
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:24
(set-logic QF_LIA)
(declare-const concat_comma_space Bool)
(declare-const len_l Int)
(declare-const len_r Int)
(declare-const alloc Int)
(assert (>= len_l 0))
(assert (>= len_r 0))
(assert (= len_r 2))
(assert (= alloc (+ len_l len_r)))
(assert (= concat_comma_space (and (<= len_l alloc) (<= (+ len_l len_r) alloc))))
(assert (not concat_comma_space))
(check-sat)
