---- MODULE Contract ----
\* sync: 39b2a4a6a7fb8fbc8c885a060dcf313ec31b72c0
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@39b2a4a
\* anchor accepted: verification/model.k:6@39b2a4a
\* anchor post: verification/model.k:6@39b2a4a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,5,6,9,10,11,13,14,15,16}
Observed == {1,5,6,9,10,11,13,14,15,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@39b2a4a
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
