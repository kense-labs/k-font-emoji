---- MODULE Contract ----
\* sync: d3ee8e16c90f5f1f0a0572e146d1e2f4821f52b9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d3ee8e1
\* anchor accepted: verification/model.k:5@d3ee8e1
\* anchor post: verification/model.k:5@d3ee8e1
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {14,15}
Observed == {14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d3ee8e1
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
