; storage_newline: storage for "\n" is exactly its logical length 1 plus one terminator byte (2 = 1 + 1)
; origin: /home/hhh/repos/Fidelity.Platform/CPU/Linux/x86_64/Console.clef:34:29
(set-logic QF_LIA)
(declare-const storage_newline Bool)
(assert (= storage_newline (= 2 (+ 1 1))))
(assert (not storage_newline))
(check-sat)
