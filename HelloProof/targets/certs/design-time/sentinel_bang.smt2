; sentinel_bang — the final storage byte of "!" is the 0x00 terminator
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:41
(set-logic QF_BV)
(declare-const sentinel_bang Bool)
(assert (= sentinel_bang (= #x00 #x00)))
(assert (not sentinel_bang))
(check-sat)

