# clinthresh 0.2.4

* A point estimate is checked against its interval in the web app, the Shiny app, `tost_ci()` and `read_ci()`. Outside the interval: an error. Far from the middle: a warning that also mentions ratios (odds, risk, hazard), whose intervals are uneven and which must be entered as natural logs. Conclusions are then read from the limits of the interval and P values are not given (`NA` in R).
* If a paper reports a 90% or 99% CI, zero and clinical importance are judged with the 95% CI calculated from it (new element `ci_95`). Before, the reported limits were used, so a 90% CI that just excluded zero was read as a real effect.
* A limit exactly on a bound counts as reaching it, as the review states ("any threshold of 6.8 points or more").
* Web app: minus signs, dashes, raised decimal points and decimal commas copied from papers are read correctly in number boxes (the browser used to drop a pasted "−"); text or missing values in pasted raw data are reported instead of skipped, which could shift the pairs; counts must be whole numbers; very small values are shown with enough decimals; thresholds in SD units are flagged; planning keeps alpha at 0.025 when the aim is switched; sample sizes up to 1,000,000 are found without delay; every invalid entry gives a specific message.
* Functions check their inputs (degrees of freedom, SDs, group sizes, events, ICC). `read_ci()` gains `df`.
* The review is cited as accepted for publication.
* New reference list with DOIs in the README and in the web app ("How to read · Cite · References"): the source of each calculation and of each worked example. Help pages give DOIs, and the LEFS row of `mcid_reference` now has one.
* `proportion_reaching()` gains `type = "final"` for scores at follow-up (PASS). Before, final scores on a scale where lower is better were read as change scores and gave no responders; that input now gives a warning unless `type` is set.
* Shiny app: reading mode no longer shows a TOST P value in the plot (`plot_equivalence()` gains `show_p`).
* The web app and the package both plan with 80% power by default (the web app used 90%).
* The check of the estimate against the interval also counts the decimals of the estimate, and `tost_ci()` and `read_ci()` gain `decimals` for numbers with trailing zeros. `power_equivalence()` checks its inputs.
* Removed the unused software paper draft (`paper/`).
* The KANON trial is shown as early minus optional reconstruction (-0.2, 95% CI -6.8 to 6.5) in every example; the help pages of `tost_ci()`, `report_sentence()` and `plot_equivalence()` used the opposite direction. Conclusions are unchanged.

# clinthresh 0.2.3

Companion software for the review "Statistically Significant, Clinically Meaningful, or Neither? Clinical Thresholds and Equivalence Testing in Sports Medicine Rehabilitation" (Current Physical Medicine and Rehabilitation Reports).

* Reading mode (`read_ci()`, web app default): for a published result, reports the range of thresholds for which each conclusion holds, with no test against a threshold chosen after the result was seen.
* Planning mode (`tost_ci()`, `tost_se()`, `tost_means()`, `tost_prop()`): equivalence, minimum-effect and non-inferiority tests against a threshold fixed in advance; one error rate, alpha = 0.025 per one-sided test, matching the reported 95% CI.
* `classify_ci()` places an interval in one of five patterns; `report_sentence()` writes the interpretation; `plot_equivalence()` plots several results against their bounds.
* Sample sizes for equivalence and non-inferiority trials (`n_equivalence()`, `n_noninferiority()`, `power_equivalence()`); SWC, SEM and MDC for performance tests (`swc()`, `sem_icc()`, `mdc()`); small-telescopes bounds (`small_telescope()`); proportion reaching a threshold (`proportion_reaching()`).
* `mcid_reference`: published thresholds with sources and DOIs, each labeled within-patient, between-group or either.
* Web app (https://zpapadakis.github.io/clinthresh/): works from a reported CI, group means and SDs, a paired difference, event counts or pasted raw data; plots have a numbered axis labeled with the effect measure and the units entered, which update as the units change; for event counts the units are fixed at percentage points and a second plot shows the risk ratio and its 95% CI on a log scale; the worked examples of the review load with one click. `run_app()` opens a Shiny version from R.
