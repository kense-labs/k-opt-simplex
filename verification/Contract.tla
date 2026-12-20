---- MODULE Contract ----
\* sync: e7b8775cd4de3a3407164eb5ad68123513f55165
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@e7b8775
\* anchor accepted: verification/model.k:6@e7b8775
\* anchor post: verification/model.k:6@e7b8775
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,5,6,9,10,11,13,14,15,16}
Observed == {1,5,6,9,10,11,13,14,15,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@e7b8775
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
