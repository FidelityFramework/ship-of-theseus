; view_comma_space — the view handed to write() for ", " is exactly 2 bytes and strictly inside its 3-byte storage (the terminator is never written)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:33
(set-logic QF_LIA)
(declare-const view_comma_space Bool)
(assert (= view_comma_space (and (= 2 2) (< 2 3))))
(assert (not view_comma_space))
(check-sat)

