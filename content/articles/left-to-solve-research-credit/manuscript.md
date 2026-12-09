# How Left to Solve Could Credit the Research Behind a Proof

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416) · [Correspondence](mailto:ilakkmanoharan@gmail.com)

When someone opens a Left to Solve profile, they should be able to see what the contributor advanced on each problem. A Lean-checked proof is one milestone. A research note can also move the work forward by recording why an approach failed, identifying a missing lemma, or giving the next contributor a result they can reuse.

I propose a **Progress by problem** view on every profile. Each problem would show the contributor’s latest milestone, the hypotheses already checked in Lean, and the steps still open. A verified step would open a map of the reduction, proof, and supporting work. Each node would link to its source and show its author, date, role, and status. When a proof or write-up documents reuse of a note, the map would link the two and show that credit on the note author’s profile. Related research would have its own labeled link. The proof record would show who submitted the proof and how many points were awarded.

## P versus NP

Left to Solve credits the R1 reduction to @Oceanswave and the Lean proof of R1.H1 to @faddat. R1.H2 is still open. The map also shows a concrete instance of reuse on a parallel SAT research branch: LemmaPilot adapted @Zauberio’s signed-unary SAT verifier for its NAE verifier. The page links the public notes, SciLayer paper, LemmaPilot write-up, PRs, and H1 credit record. [Explore the P versus NP map](https://ilakk-manoharan.vercel.app/projects/lemmapilot/progress-maps#p-versus-np).

## Collatz conjecture

The Collatz map follows the finite H1 target from the parent reduction PR to the merged proof credited to @ilakkmanoharan. The result checks a 240-step even-count bound for eligible starts from 10,000 through 32,767. The sibling H2 is still open, and the parity-fractal preprint appears alongside the proof path as related work. Both examples concern verified steps within open problems. [Explore the Collatz map](https://ilakk-manoharan.vercel.app/projects/lemmapilot/progress-maps#collatz).

Guillaume Baud, could Left to Solve make these maps available on every contributor’s profile? Readers could follow a checked result back to the people and sources behind it, and contributors could find the open hypothesis where their work can help next.
