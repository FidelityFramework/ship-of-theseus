; storage_hello — storage for "Hello" is exactly its logical length 5 plus one terminator byte (6 = 5 + 1)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:15:25
(set-logic QF_LIA)
(declare-const storage_hello Bool)
(assert (= storage_hello (= 6 (+ 5 1))))
(assert (not storage_hello))
(check-sat)

