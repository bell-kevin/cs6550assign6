# Assignment 6 Grade Estimate (No Official Rubric)

## Estimated score: **95 / 100**

Because there is no published rubric, this estimate is based on requirement coverage, technical correctness, evidence quality, and probable instructor tolerance for implementation choices.

## Question 1 (40 points): **39 / 40**

### Requirement coverage
- Uses the exact query from the prompt and runs it on the big dataset loaded from `DDL.sql` + `largeRelationsInsertFile.sql`.
- Generates execution plans before and after creating a non-clustered index equivalent (`CREATE INDEX ... ON instructor(name)` in PostgreSQL).
- Compares both plans and explains why the optimizer still favors a sequential scan on `instructor`.
- Includes repeated timing benchmarks plus artifacts to support conclusions.

### Why this likely scores very high
- The analysis is conceptually correct: indexing `instructor(name)` does not materially affect this query because joins are on `ID`, `instructor` is small, and major cost is elsewhere.
- The explanation demonstrates optimizer reasoning rather than only showing screenshots.

### Possible deduction risk
- Prompt wording references SQL Server tools; this solution is in PostgreSQL. Since your instructor previously accepted PostgreSQL (Assignment 4 with 100%), this is probably a very small or zero deduction.

## Question 2 (60 points): **56 / 60**

### Requirement coverage
- Starts from the post-Lamport state and shows intermediate steps for:
  - Insert `Dave`
  - Insert `Dona` (with split/promotion)
  - Delete `Katz`
  - Delete `Kim`
- Final tree state is coherent and operation sequence is internally consistent.

### Why this is strong
- Includes explicit intermediate tree states, not just initial/final diagrams.
- Diagram is clear and readable.

### Possible deduction risk
- The assignment submission types list PNG/JPEG/PDF/docx. An `.svg` may be rejected by strict file-type validation in Canvas even if content is correct.
- If accepted, grading should focus on correctness and likely remain high.

## Practical grading outlook
- **Most likely:** high A range (around **95/100**).
- **Conservative floor:** low A-/high B+ if your instructor strictly enforces SQL Server wording or specific file extensions.

## Submission advice
- Keep your requested source deliverables (`Assignment6_q1.tex`, `Assignment6_q2.svg`) for Overleaf/editability.
- At upload time, if Canvas blocks SVG, export `Assignment6_q2.svg` to PNG/PDF so you do not lose points on format-only issues.
