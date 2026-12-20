---- MODULE Contract ----
\* sync: f9f0bca3645cd391782799d56f18699c8cd62f46
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f9f0bca
\* anchor accepted: verification/model.k:5@f9f0bca
\* anchor post: verification/model.k:5@f9f0bca
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6,8}
Observed == {4,6,8}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f9f0bca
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
