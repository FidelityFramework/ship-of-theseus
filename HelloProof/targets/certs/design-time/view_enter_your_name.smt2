; view_enter_your_name — the view handed to write() for "Enter your name: " is exactly 17 bytes and strictly inside its 18-byte storage (the terminator is never written)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:19:18
(set-logic QF_LIA)
(declare-const view_enter_your_name Bool)
(assert (= view_enter_your_name (and (= 17 17) (< 17 18))))
(assert (not view_enter_your_name))
(check-sat)

