; view_bang — the view handed to write() for "!" is exactly 1 bytes and strictly inside its 2-byte storage (the terminator is never written)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:41
(set-logic QF_LIA)
(declare-const view_bang Bool)
(assert (= view_bang (and (= 1 1) (< 1 2))))
(assert (not view_bang))
(check-sat)

