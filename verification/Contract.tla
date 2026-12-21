---- MODULE Contract ----
\* sync: 0b33c6c4e22c7d5ce389032d01db7ff9881b7887
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0b33c6c
\* anchor accepted: verification/model.k:5@0b33c6c
\* anchor post: verification/model.k:5@0b33c6c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6,8}
Observed == {4,6,8}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0b33c6c
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
