; storage_comma_space — storage for ", " is exactly its logical length 2 plus one terminator byte (3 = 2 + 1)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:33
(set-logic QF_LIA)
(declare-const storage_comma_space Bool)
(assert (= storage_comma_space (= 3 (+ 2 1))))
(assert (not storage_comma_space))
(check-sat)

