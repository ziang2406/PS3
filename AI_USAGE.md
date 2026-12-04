# AI Usage Summary

This document summarizes the AI interactions recorded for this problem set. Its primary evidence is `AI_INTERACTIONS.md`, the Git history, and comparisons of the cited pre-interaction snapshots with the corresponding post-interaction commits. Descriptions of work outside an AI interaction are limited to changes visible in Git. Where the record does not establish a fact, the entry says so rather than inferring it.

The interaction counts below cover the 19 entries expressly documented in `AI_INTERACTIONS.md`. The history also contains repository-level commits such as `Initialize PS3 repository`, `Add PS3 traceable prompt skill`, and several `finish` or formatting commits. Because those commits do not contain a corresponding interaction record that establishes whether or how AI was used, they are treated only as evidence of repository state or subsequent work and are not counted as separate AI interactions.

## Summary by problem set item

| Problem set item | AI interactions | Main types of AI assistance |
|---|---:|---|
| Q1(a--d) | 1 | Formatting or translation |
| Q1(e) | 6 | Empirical coding; economic reasoning review; formatting or translation; other specification review |
| Q2(a--d) | 3 | Formatting or translation; math review |
| Q2(e) | 1 | Empirical coding |
| Q3(a--e) | 2 | Economic reasoning review; formatting or translation |
| Q4(a) | 2 | Empirical coding; other numerical implementation |
| Q4(b) | 1 | Empirical coding; other numerical implementation |
| Q4(c) | 1 | Empirical coding; other numerical implementation |
| Module 5 conceptual questions | 2 | Economic reasoning review |
| **Total** | **19** | |

## Question 1(a--d)

### Interaction 1: Handwriting transcription

1. **Purpose.** The student asked AI to read `Q1.pdf` and transcribe the handwritten answers to Q1(a--d) into the LaTeX solution word for word.
2. **Work before AI.** At pre-interaction commit `af731cce48d56a56acc64baf16151b949a669a66`, `solution.tex` contained the document structure and empty Q1(a--d) subsection headings. The handwritten source existed in `Q1.pdf`.
3. **AI assistance.** AI visually read six handwritten pages, transcribed the prose and equations, reflowed one wide equation, and compiled the solution PDF. The interaction record states that no mathematical or economic correction was made.
4. **AI modifications.** AI changed `solution.tex`, regenerated `solution.pdf`, and appended the interaction record to `AI_INTERACTIONS.md`.
5. **Substantive decisions.** None shown. Splitting a wide display was a formatting choice.
6. **State after AI.** Commit `32654ce` added 253 lines to `solution.tex`, populated Q1(a--d), regenerated the PDF, and added the audit entry.
7. **Subsequent student work.** Before the next Q1 interaction, commit `274f089` captured a new empirical specification in `prompts/1e.md`. No other relevant change to Q1(a--d) is shown in that interval.
8. **Type of AI use.** Formatting or translation.

## Question 1(e)

### Interaction 1: Empirical specification review

1. **Purpose.** The student asked AI to follow the empirical instructions in `prompts/1e.md`.
2. **Work before AI.** At `274f089dc9a8e074746cfbaf98007a87d6766cd0`, the repository contained a student-provided PCA and regression specification plus `data/25_Portfolios.csv` and `data/FF3.csv`; no Q1(e) implementation files existed.
3. **AI assistance.** AI inspected the prompt and data structure, identified that the portfolio file contained value-weighted and equal-weighted panels but the prompt did not choose one, noted an invalid HAC step cross-reference, and paused implementation for clarification.
4. **AI modifications.** Only `AI_INTERACTIONS.md` was changed.
5. **Substantive decisions.** AI made no empirical selection and left the portfolio-weighting choice to the student.
6. **State after AI.** Commit `5a66db5` added only the audit entry; no analysis code or results were created.
7. **Subsequent student work.** Commit `d4e2404` changed `prompts/1e.md` to select value-weighted monthly returns and corrected the HAC cross-reference.
8. **Type of AI use.** Other: empirical specification review.

### Interaction 2: Initial empirical implementation

1. **Purpose.** The student again asked AI to follow the now-updated Q1(e) prompt.
2. **Work before AI.** At `d4e2404e74ac93c3a90dd27ee5b02321678f715d`, the prompt specified value-weighted portfolio returns, chronological merging, decimal excess returns, centered unscaled PCA, volatility normalization, market and FF3 regressions, and Bartlett Newey--West inference. The data files existed; the requested code and outputs did not.
3. **AI assistance.** AI generated an R implementation for the join, excess returns, PCA, normalization, six OLS regressions, and HAC inference; ran it; and checked sample dates, output counts, finite results, and normalized volatilities.
4. **AI modifications.** AI created `code/1e.R`, `figures/1e.csv`, `figures/1e_market.tex`, and `figures/1e_FF3.tex`, and updated `AI_INTERACTIONS.md`.
5. **Substantive decisions.** None shown beyond the student specification. The implementation retained the signs returned by `prcomp`.
6. **State after AI.** Commit `6a8267e` added the complete R analysis, 7,376 lines of CSV output, two TeX regression tables, and the audit entry. The merged sample reported in the record was July 1926--September 2026 with 1,203 observations.
7. **Subsequent student work.** The next snapshot, `7a4f529`, added instructions to orient PC loadings and form PC portfolio returns and also added Q1(e) material to `solution.tex` and `solution.pdf`.
8. **Type of AI use.** Empirical coding.

### Interaction 3: Rerun under revised PC-portfolio instructions

1. **Purpose.** The student asked AI to rerun Q1(e) after updating the instructions.
2. **Work before AI.** At `7a4f529d62b369c7511830e6493a6e78e825898a`, the prior R implementation and outputs existed. The revised prompt required loading orientation and projection of raw excess returns into PC portfolio returns; the solution contained a Q1(e) discussion and a static FF3 table.
3. **AI assistance.** AI updated the code to orient loadings to nonnegative sums, project raw excess returns on those loadings, normalize PC portfolio returns, and rerun both regression sets. It regenerated the CSV and TeX tables, replaced the stale inline table with inputs of generated tables, and rebuilt the PDF.
4. **AI modifications.** AI changed `code/1e.R`, all three Q1(e) figure/output files, `solution.tex`, `solution.pdf`, and `AI_INTERACTIONS.md`.
5. **Substantive decisions.** Loading orientation and raw-return projection came from the revised prompt, not from AI. No additional substantive choice is shown.
6. **State after AI.** Commit `657de23` revised the analysis and results, updated both tables, and integrated them into the solution.
7. **Subsequent student work.** Snapshot `5d73b9e` recorded a substantial expansion and rearrangement of the Q1(e) solution text before the next layout request.
8. **Type of AI use.** Empirical coding; formatting or translation.

### Interaction 4: LaTeX layout

1. **Purpose.** The student asked AI to improve spacing of the Q1(e) text and tables.
2. **Work before AI.** At `5d73b9e8b8432ec806e3450171fdafe00cc2c7be`, the Q1(e) analysis, generated tables, and expanded solution discussion already existed.
3. **AI assistance.** AI aligned regression equations, widened table columns, added spacing between coefficient groups and around headings and notes, rebuilt the PDF, and checked for overfull boxes.
4. **AI modifications.** AI changed `solution.tex`, regenerated `solution.pdf`, and updated `AI_INTERACTIONS.md`.
5. **Substantive decisions.** None. The record states that prose, regression terms, estimates, and notes were preserved.
6. **State after AI.** Commit `803d7a5` made 46 lines of layout-oriented edits in `solution.tex` and regenerated the PDF.
7. **Subsequent student work.** Commit `85d25a3` added LaTeX auxiliary/build files but no substantive source change. The next pre-interaction snapshot, `6a56cc9`, was empty.
8. **Type of AI use.** Formatting or translation.

### Interaction 5: PC2 hedging-portfolio interpretation

1. **Purpose.** The student asked whether the Q1(d) hedging portfolio should be identified with raw PC2 or with `PC2 - beta*xRm`.
2. **Work before AI.** At `6a56cc9df5a98e9d7d5bdb0a66357e61ae8b49da`, the Q1 derivation, empirical estimates, and market regression table already existed. No new repository changes were included in that snapshot.
3. **AI assistance.** AI explained that subtracting PC2's market-only beta times the market excess return removes fitted market exposure while retaining the intercept, and distinguished this hedged strategy from a demeaned OLS residual and from proof of an optimal hedge.
4. **AI modifications.** Only `AI_INTERACTIONS.md` was changed.
5. **Substantive decisions.** AI suggested using the market-only slope to identify the Q1(d) analogue and cautioned that a significant alpha does not prove optimality.
6. **State after AI.** Commit `88c2b42` added only the conceptual-review audit entry; the solution and code were unchanged.
7. **Subsequent student work.** Snapshot `4177f40` recorded 37 added or revised lines in `solution.tex` and rebuilt LaTeX artifacts before the later spacing request. The exact reasoning behind those changes is not shown in the available record.
8. **Type of AI use.** Economic reasoning review.

### Interaction 6: Spacing below regression tables

1. **Purpose.** The student asked AI to fix spacing between the Q1(e) tables and the following paragraph.
2. **Work before AI.** At `4177f4041b18104e65c8a048c8ee7a379031b6ac`, the generated tables and subsequent discussion were already in `solution.tex` and the PDF.
3. **AI assistance.** AI added vertical space after the second table's notes, rebuilt the PDF, and visually checked page 7. It noted an unrelated pre-existing overfull-line warning.
4. **AI modifications.** AI changed `solution.tex`, regenerated `solution.pdf`, and updated `AI_INTERACTIONS.md`.
5. **Substantive decisions.** None.
6. **State after AI.** Commit `0675628` made a one-line spacing change in `solution.tex`, regenerated the PDF, and added the audit entry.
7. **Subsequent student work.** Commit `c8bc8f9` added the Q2 factor PDF and CSV. No later Q1(e) change before the next logged AI interaction is shown.
8. **Type of AI use.** Formatting or translation.

## Question 2(a--d)

### Interaction 1: Handwriting transcription

1. **Purpose.** The student asked AI to transcribe handwritten Q2(a--d), specifying that the y-shaped symbol was gamma.
2. **Work before AI.** At `b3f6c2034ff52d9748723c5e17b5bdb5de1d5854`, `Q2.pdf` had just been added and the Q2 subsections in `solution.tex` were empty.
3. **AI assistance.** AI read six handwritten pages, typeset the prose and equations, and rebuilt the PDF. It could not determine the operator before the final covariance term in one Q2(b) equation and left a source comment for confirmation.
4. **AI modifications.** AI changed `solution.tex`, regenerated `solution.pdf`, and updated `AI_INTERACTIONS.md`.
5. **Substantive decisions.** None. The unclear operator was not guessed.
6. **State after AI.** Commit `a27d446` added 238 lines to `solution.tex`, populating Q2(a--d), and regenerated the PDF.
7. **Subsequent student work.** Snapshot `ddd7e0a` recorded extensive solution and build changes before the clarification. The available record does not identify the purpose of every intervening edit.
8. **Type of AI use.** Formatting or translation.

### Interaction 2: Covariance-sign transcription clarification

1. **Purpose.** The student instructed AI to insert a minus sign before the previously unclear covariance term.
2. **Work before AI.** At `ddd7e0a5a9a83acb3125cbacb4f3f2a07574f3cd`, the transcribed Q2 solution existed with a source comment marking the unresolved operator. An earlier empty snapshot commit, `21bcf38`, also appears in the history.
3. **AI assistance.** AI inserted the student-confirmed minus sign, removed the clarification comment, and rebuilt the PDF.
4. **AI modifications.** AI changed `solution.tex`, regenerated `solution.pdf`, and updated `AI_INTERACTIONS.md`.
5. **Substantive decisions.** None by AI; the sign was supplied by the student.
6. **State after AI.** Commit `21d49fc` made a three-line source change resolving the operator and regenerated the PDF.
7. **Subsequent student work.** Commit `f92fdbd` (`finish 2a-d`) revised 30 lines of `solution.tex` and rebuilt the solution. The commit record shows the edits but does not state the reasoning behind them.
8. **Type of AI use.** Formatting or translation.

### Interaction 3: Volatility-news sign review

1. **Purpose.** The student asked AI to confirm whether the covariance with volatility news in the final Q2(d) derivation should be subtracted.
2. **Work before AI.** At `b11d3ec2b9ee9030f59a207c3967845660b92da3`, the Q2(d) derivation was present in `solution.tex`; the final equation displayed a plus sign.
3. **AI assistance.** AI checked the existing substitution and explained that multiplying the volatility-news coefficient by gamma minus one yields a negative squared coefficient, confirming the student's proposed minus sign.
4. **AI modifications.** Only `AI_INTERACTIONS.md` was changed.
5. **Substantive decisions.** AI confirmed the mathematical sign implied by the preceding derivation but did not edit the solution.
6. **State after AI.** Commit `368c1e5` added only the review record; the displayed derivation remained unchanged in that commit.
7. **Subsequent student work.** Commit `cf84e6f` added and formatted Q2(e) material in `solution.tex` and rebuilt the PDF. The available record does not show a Q2(d) sign correction in that immediate commit.
8. **Type of AI use.** Math review.

## Question 2(e)

### Interaction 1: Linear-SDF GMM implementation

1. **Purpose.** The student asked AI to execute the empirical design in `prompts/2e.md`.
2. **Work before AI.** At `5cd08c96b278c77dd6f13c15a7d30e99d3dc804b`, the repository contained the student-authored four-moment, four-parameter linear-SDF GMM specification and `data/ICAPMfactors_2024.csv`; no Q2(e) code or generated result files existed.
3. **AI assistance.** AI implemented the just-identified moment equations, solved the linear sample system, computed Bartlett Newey--West inference with automatic bandwidth and no prewhitening, generated raw and standardized factor-loading results, and verified near-zero moments, positive standard errors, and TeX compilation.
4. **AI modifications.** AI created `code/2e.R`, `figures/2e.R`, and `figures/2e.tex`, and updated `AI_INTERACTIONS.md`.
5. **Substantive decisions.** The moment conditions, normalization, identity weighting, and HAC specification came from the prompt. AI made the output-format choice to store the requested R result as a `dget`-readable serialized object.
6. **State after AI.** Commit `d0b2ea3` added 85 lines of R code and the R and TeX result files. The record reports January 1928--December 2024, 1,164 observations, and selected HAC lag 8.
7. **Subsequent student work.** The next Q2-related snapshot, `b11d3ec`, added Q2(e) discussion to `solution.tex`; later commit `cf84e6f` further integrated the Q2(e) output and rebuilt the solution.
8. **Type of AI use.** Empirical coding.

## Question 3(a--e)

### Interaction 1: Steady-state log-surplus interpretation

1. **Purpose.** The student asked whether bar s denotes steady-state consumption surplus when there is no growth.
2. **Work before AI.** At `1bd8f114787b11976ea3906f5085ad12434ee791`, no new repository change accompanied the snapshot. The course Module 5 materials were present; Q3 had not yet been transcribed into the solution.
3. **AI assistance.** AI clarified that bar s is the steady state or unconditional mean of the log surplus-to-consumption ratio and that the state remains there when the consumption-growth innovation is zero, even though consumption grows at mean rate g.
4. **AI modifications.** Only `AI_INTERACTIONS.md` was changed.
5. **Substantive decisions.** AI suggested saying “no consumption-growth shock” or “growth at its mean g” instead of “no growth.”
6. **State after AI.** Commit `082a5ca` added only the conceptual-review record.
7. **Subsequent student work.** Snapshot `f0bf3b3` added `Q3.pdf` before the transcription interaction.
8. **Type of AI use.** Economic reasoning review.

### Interaction 2: Handwriting transcription

1. **Purpose.** The student asked AI to transcribe all handwritten Q3 answers, specifying gamma for the y-shaped symbol.
2. **Work before AI.** At `f0bf3b3a3a91c1c7819316e65a48936eb8c000fd`, `Q3.pdf` existed and the Q3(a--e) subsections in `solution.tex` were empty.
3. **AI assistance.** AI read ten handwritten pages, transcribed prose and equations, formatted long displays, and rebuilt the solution PDF. The interaction record reports no unresolved handwriting ambiguity and no substantive correction.
4. **AI modifications.** AI changed `solution.tex`, regenerated `solution.pdf`, and updated `AI_INTERACTIONS.md`.
5. **Substantive decisions.** None shown.
6. **State after AI.** Commit `0857ce4` added 468 lines to `solution.tex`, populated Q3(a--e), and rebuilt the PDF.
7. **Subsequent student work.** Commit `03eb427` (`finish 3`) revised 49 lines of `solution.tex` and rebuilt the solution. Later commit `d96602d` made further Q3(e) formatting changes. The history shows these changes but does not document their reasoning.
8. **Type of AI use.** Formatting or translation.

## Question 4(a)

### Interaction 1: Numerical price-dividend solution

1. **Purpose.** The student asked AI to implement `prompts/4a.md`, which specified the Campbell--Cochrane calibration, state process, quadrature, fixed-point equation, validation, and outputs.
2. **Work before AI.** At `87bd8d37c1f3d9e512823a1e6029e4c776cebb58`, the full numerical specification existed in `prompts/4a.md`; no Q4(a) code or result files existed.
3. **AI assistance.** AI implemented correlated two-dimensional Gauss--Hermite quadrature, interpolation, fixed-point iteration, convergence and boundary diagnostics, a finer validation run, CSV output, and a plot. It ran and validated the code and inspected the rendered plot.
4. **AI modifications.** AI created `code/4a.R`, `figures/4a_PD.csv`, and `figures/4a_PD.pdf`, and updated `AI_INTERACTIONS.md`.
5. **Substantive decisions.** AI selected numerical resolutions: 1,801 base-grid points with 21 nodes per shock and 2,201 validation-grid points with 25 nodes per shock. It used explicit log-linear extrapolation for remote out-of-grid states after ordinary linear extrapolation was unstable. These are numerical implementation choices; no change to the model equations is shown.
6. **State after AI.** Commit `fe376c0` added 216 lines of R code, 1,802 CSV lines, the PDF plot, and the audit entry. The fixed-point tolerance was `1e-9`; the record reports no out-of-grid quadrature weight for `s >= bar(s)-4` and about 1.45% maximum validation difference for `s >= bar(s)-1`.
7. **Subsequent student work.** Snapshot `1baab1e` revised the prompt to divide the reported monthly-denominator price-dividend ratio by 12 and changed the requested plot format from PDF to PNG.
8. **Type of AI use.** Empirical coding; other numerical implementation.

### Interaction 2: Annualized-dividend denominator rerun

1. **Purpose.** The student asked AI to rerun Q4(a) after defining `PD_annual(s) = PD_monthly(s)/12` while keeping iteration unchanged.
2. **Work before AI.** At `1baab1ea8410d2f54cedc67848039daf1fdebfd0`, the monthly fixed-point implementation and outputs existed, and the revised prompt explicitly supplied the annualization rule and PNG output requirement.
3. **AI assistance.** AI left the fixed-point calculation unchanged, applied division by 12 only when constructing reported output, regenerated the CSV and plot, and numerically compared the new CSV with the prior committed results divided by 12.
4. **AI modifications.** AI changed `code/4a.R` and `figures/4a_PD.csv`, created `figures/4a_PD.png`, removed the obsolete `figures/4a_PD.pdf`, and updated `AI_INTERACTIONS.md`.
5. **Substantive decisions.** None by AI. The annualization rule came directly from the revised prompt.
6. **State after AI.** Commit `8ed4bec` replaced the PDF with a PNG and changed the reported price-dividend range from the monthly-denominator scale to approximately 6.0713--45.2890. The recorded comparison error was `8.527e-14`.
7. **Subsequent student work.** Commit `b48f43d` changed two lines in `code/4a.R`, regenerated the PNG, added Q4(a) content to `solution.tex`, and rebuilt the solution. The record does not state the motivation for the two code-line changes.
8. **Type of AI use.** Empirical coding; other numerical implementation.

## Question 4(b)

### Interaction 1: Expected equity and risk-free returns

1. **Purpose.** The student asked AI to implement `prompts/4b.md` using the Q4(a) solution.
2. **Work before AI.** At `5719b1b56366158ffc021b9ccffa60fb3567dfdc`, the prompt supplied the expected monthly log equity-return equation, constant log risk-free-rate equation, annualization rule, and output requirements. The Q4(a) monthly `PD(s)` implementation already existed; no Q4(b) code or outputs existed.
3. **AI assistance.** AI reused the Q4(a) calibration, quadrature, interpolation, grid, and monthly-dividend price-dividend ratio; calculated expected monthly equity returns and the constant monthly risk-free rate; annualized them; generated CSV and PDF outputs; and checked dimensions, finiteness, annualization identities, and rendering.
4. **AI modifications.** AI created `code/4b.R`, `figures/4b_returns.csv`, and `figures/4b_returns.pdf`, and updated `AI_INTERACTIONS.md`.
5. **Substantive decisions.** None shown. The equations and use of the unannualized `PD(s)` came from the prompt.
6. **State after AI.** Commit `23253a6` added 70 lines of R code, 1,802 CSV lines, and the plot. The record reports annualized expected log equity returns from about -10.0489% to 29.8956% over the full grid and an annualized log risk-free rate of about 1.5877%.
7. **Subsequent student work.** Commit `4b06296` added Q4(b) material to `solution.tex` and rebuilt the solution. Commit `1332e15` later revised solution derivations and rendering, including some Q4 prose formatting. The history does not identify these as AI interactions.
8. **Type of AI use.** Empirical coding; other numerical implementation.

## Question 4(c)

### Interaction 1: Long-run return simulation

1. **Purpose.** The student asked AI to implement the 500,000-month simulation in `prompts/4c.md` and report annual excess-return moments.
2. **Work before AI.** At `9119224f91ab29ab46512667928d34ceebb33757`, the prompt specified correlated shocks, recursive state simulation, monthly equity and risk-free returns, non-overlapping 12-month aggregation, and the requested mean, volatility, and Sharpe ratio. Q4(a) and Q4(b) code already existed; no Q4(c) implementation or outputs existed.
3. **AI assistance.** AI generated the simulation code, simulated shocks and states, used the original monthly-dividend `PD(s)` in returns, aggregated complete annual blocks, calculated moments, checked simulated shock moments and grid coverage, validated the CSV, and compiled the TeX table in a standalone wrapper.
4. **AI modifications.** AI created `code/4c.R`, `figures/4c_simulation_summary.csv`, and `figures/4c_simulation_summary.tex`, and updated `AI_INTERACTIONS.md`.
5. **Substantive decisions.** AI chose fixed seed `8200`, which the prompt required but did not numerically specify. Excluding the final eight months followed mechanically from using complete non-overlapping 12-month blocks.
6. **State after AI.** Commit `44790cd` added 106 lines of R code and the two result files. The recorded results were 4.3413% mean annual excess log return, 15.4380% annual volatility, and a 0.2812 Sharpe ratio from 41,666 complete years. The simulated state range was approximately -7.320294 to -2.328920 with zero states outside the Q4(a) grid.
7. **Subsequent student work.** Not shown in the available record after commit `44790cd` and before creation of this summary.
8. **Type of AI use.** Empirical coding; other numerical implementation.

## Module 5 conceptual questions

### Interaction 1: Two-period CCAPM endowment-economy interpretation

1. **Purpose.** The student asked whether individual demand is endogenous but aggregate equilibrium demand is exogenous in the two-period endowment economy.
2. **Work before AI.** At `be0057612946533afc9488ab3a8925bf9bd0ee2f`, no repository change accompanied the snapshot. The Module 5 course materials were present.
3. **AI assistance.** AI explained that individual demand is chosen endogenously and aggregate demand is also an equilibrium outcome, but market clearing makes aggregate consumption equal the exogenously specified aggregate endowment.
4. **AI modifications.** Only `AI_INTERACTIONS.md` was changed.
5. **Substantive decisions.** AI suggested describing aggregate consumption demand as endogenous but equal to exogenous aggregate endowment in equilibrium, rather than calling aggregate demand itself exogenous.
6. **State after AI.** Commit `d7fbb58` added only the conceptual-review record.
7. **Subsequent student work.** The next snapshot, `a03ef81`, was empty and began a separate Module 5 conceptual question. No relevant source-file change is shown.
8. **Type of AI use.** Economic reasoning review.

### Interaction 2: Disaster-size distribution

1. **Purpose.** The student asked whether disaster magnitude in the constant-risk power-utility CCAPM is iid normal.
2. **Work before AI.** At `a03ef81c37a505997501063ca7f5c54e8ba08dff`, no repository change accompanied the snapshot. The Module 5 materials were present.
3. **AI assistance.** AI distinguished the baseline iid but otherwise unspecified disaster-size distribution from a later normal approximation used for a closed-form risk-free-rate adjustment.
4. **AI modifications.** Only `AI_INTERACTIONS.md` was changed.
5. **Substantive decisions.** AI suggested describing disaster size as iid with a time-invariant distribution and adding normality only when invoking the approximation.
6. **State after AI.** Commit `3528371` added only the conceptual-review record.
7. **Subsequent student work.** The next relevant snapshot, `1bd8f11`, was empty and began the separate Q3(e) interpretation question. No Module 5 source-file change is shown.
8. **Type of AI use.** Economic reasoning review.
