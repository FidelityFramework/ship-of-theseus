; storage_bang — storage for "!" is exactly its logical length 1 plus one terminator byte (2 = 1 + 1)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:41
(set-logic QF_LIA)
(declare-const storage_bang Bool)
(assert (= storage_bang (= 2 (+ 1 1))))
(assert (not storage_bang))
(check-sat)

