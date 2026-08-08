; sentinel_enter_your_name — the final storage byte of "Enter your name: " is the 0x00 terminator
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:19:18
(set-logic QF_BV)
(declare-const sentinel_enter_your_name Bool)
(assert (= sentinel_enter_your_name (= #x00 #x00)))
(assert (not sentinel_enter_your_name))
(check-sat)

