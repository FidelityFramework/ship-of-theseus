; layout_user_strings — the 4 user string storages, laid out consecutively, occupy pairwise-disjoint ranges spanning exactly 29 bytes
; born at: HelloWorld.clef (all reachable string literals)
(set-logic QF_LIA)
(declare-const layout_user_strings Bool)
(declare-const b0 Int)
(declare-const b1 Int)
(declare-const b2 Int)
(declare-const b3 Int)
(assert (>= b0 0))
(assert (= b1 (+ b0 3)))
(assert (= b2 (+ b1 2)))
(assert (= b3 (+ b2 6)))
(assert (= layout_user_strings (and (or (<= (+ b0 3) b1) (<= (+ b1 2) b0)) (or (<= (+ b0 3) b2) (<= (+ b2 6) b0)) (or (<= (+ b0 3) b3) (<= (+ b3 18) b0)) (or (<= (+ b1 2) b2) (<= (+ b2 6) b1)) (or (<= (+ b1 2) b3) (<= (+ b3 18) b1)) (or (<= (+ b2 6) b3) (<= (+ b3 18) b2)) (= (+ b3 18) (+ b0 29)))))
(assert (not layout_user_strings))
(check-sat)


