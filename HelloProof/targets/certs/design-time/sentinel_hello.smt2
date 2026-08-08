; sentinel_hello — the final storage byte of "Hello" is the 0x00 terminator
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:15:25
(set-logic QF_BV)
(declare-const sentinel_hello Bool)
(assert (= sentinel_hello (= #x00 #x00)))
(assert (not sentinel_hello))
(check-sat)

