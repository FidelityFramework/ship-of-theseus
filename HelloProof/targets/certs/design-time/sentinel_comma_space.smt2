; sentinel_comma_space — the final storage byte of ", " is the 0x00 terminator
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:33
(set-logic QF_BV)
(declare-const sentinel_comma_space Bool)
(assert (= sentinel_comma_space (= #x00 #x00)))
(assert (not sentinel_comma_space))
(check-sat)

