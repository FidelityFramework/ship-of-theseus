; view_hello — the view handed to write() for "Hello" is exactly 5 bytes and strictly inside its 6-byte storage (the terminator is never written)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:15:25
(set-logic QF_LIA)
(declare-const view_hello Bool)
(assert (= view_hello (and (= 5 5) (< 5 6))))
(assert (not view_hello))
(check-sat)

