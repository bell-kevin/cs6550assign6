# Assignment 6 Grade Estimate (No Official Rubric)

## Estimated score: **93 / 100**

Because there is no published grading rubric, this estimate is based on direct alignment with the assignment requirements and expected instructor emphasis (correctness, completeness, evidence, and clarity).

## Question 1 (40 points): **38 / 40**

### What is strong
- Query from prompt is reproduced exactly.
- Big dataset was loaded and validated.
- Execution plans were generated before and after creating a non-clustered index on `instructor(name)`.
- Comparison is clear: plan shape is effectively unchanged; index is not selected; explanation is technically correct.
- Includes repeated benchmark runs and supporting artifacts.

### Possible deductions
- Assignment explicitly references SQL Server Management Studio; work is reproduced in PostgreSQL. The conceptual objective is met, but an instructor could deduct a small amount for platform mismatch if SQL Server was strictly required.

## Question 2 (60 points): **56 / 60**

### What is strong
- Intermediate steps are shown for both insertions (`Dave`, `Dona`) and both deletions (`Katz`, `Kim`).
- B+ tree structural updates (split, promote, merge, and final state) are coherent and match the chapter slide progression around Lamport insertion/deletion examples.
- Output is in a clean SVG deliverable that is easy to read and submit.

### Possible deductions
- If an instructor expects a specific visual format identical to lecture notation, minor representation/style differences in the SVG could cost a few points.

## Submission-format alignment check
- Q1 is available as a `.tex` file that compiles in Overleaf into PDF.
- Q2 is available as an `.svg` file (the assignment requested PNG/JPEG/PDF/docx; if strict file-type enforcement is applied in Canvas, convert SVG to PNG/PDF at submission time).

## Bottom line
- Likely grade band: **A-** (possibly low A) depending on whether the instructor enforces SQL Server and strict upload formats.
