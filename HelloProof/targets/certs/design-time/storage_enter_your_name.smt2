; storage_enter_your_name — storage for "Enter your name: " is exactly its logical length 17 plus one terminator byte (18 = 17 + 1)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:19:18
(set-logic QF_LIA)
(declare-const storage_enter_your_name Bool)
(assert (= storage_enter_your_name (= 18 (+ 17 1))))
(assert (not storage_enter_your_name))
(check-sat)

