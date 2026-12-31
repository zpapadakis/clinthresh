# clinthresh

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24022248.svg)](https://doi.org/10.5281/zenodo.24022248) [![Web app](https://img.shields.io/badge/web%20app-open-1f6f8b)](https://zpapadakis.github.io/clinthresh/)

**Clinical thresholds, equivalence tests and replicability tools for sports medicine research**

A non-significant P value does not show that two treatments are equivalent, and a significant one does not show that an effect matters. `clinthresh` helps clinicians, authors and reviewers read a result against a threshold of clinical importance instead of against zero. It works from the numbers printed in an abstract, so you do not need the raw data.

It accompanies the invited review *Statistically Significant, Clinically Meaningful, or Neither? Clinical Thresholds and Equivalence Testing in Sports Medicine Rehabilitation* (Current Physical Medicine and Rehabilitation Reports, 2027).

## No R? Use the web app

**[Open the free web app](https://zpapadakis.github.io/clinthresh/)** to interpret a published result (from the reported CI, group means and SDs, a paired difference, event counts, or your own pasted data), test non-inferiority, plan a trial, compute SWC and MDC, or browse the threshold table. It runs entirely in your browser; nothing you type is sent anywhere. Each result comes with a sentence for your results and one for your methods, and the worked examples from the review load with one click. (`run_app()` opens a Shiny version from R that reads a reported confidence interval, plans equivalence and non-inferiority trials, computes SWC and MDC and shows the threshold table; the other input modes, including event counts and the risk ratio, are in the web app.)

## Install

```r
# install.packages("remotes")
remotes::install_github("zpapadakis/clinthresh")
```

## What it does

| Question | Function |
|---|---|
| I am reading a published trial: for which thresholds does each conclusion hold? (no test against a post hoc threshold) | `read_ci()`, `classify_ci()` |
| I fixed a threshold in my protocol: test equivalence, importance or non-inferiority | `tost_ci()` |
| I have an estimate and a standard error | `tost_se()` |
| I have group means and SDs (or a paired difference) | `tost_means()` |
| I have event counts in two groups | `tost_prop()` |
| Write the interpretation for me | `report_sentence()` |
| Plot several results against their bounds | `plot_equivalence()` |
| How many participants does an equivalence or non-inferiority trial need? | `n_equivalence()`, `n_noninferiority()`, `power_equivalence()` |
| What change in a performance test is worthwhile, and can the test detect it? | `swc()`, `sem_icc()`, `mdc()` |
| What bound should a replication be tested against? | `small_telescope()` |
| What proportion of patients reached the MCID? | `proportion_reaching()` |
| What thresholds have been published for KOOS, IKDC, VISA-P, LEFS, FAAM, ASES, DASH, pain NRS, ODI? | `mcid_reference` |
| Point-and-click version | `run_app()` |

## Reading a published trial versus planning one

Tests against a threshold keep their error rate only when the threshold was fixed before the data were seen, as in a protocol. A clinician reading a finished trial sees the result first, so `read_ci()` gives no P value against a threshold. It reports the range of thresholds for which each conclusion holds and, if you supply a threshold published independently of the trial, the pattern of the interval against it. The web app does the same in its default reading mode; planning mode runs the tests.

## Example: a "negative" ACL trial that is really informative

The KANON trial found a 2-year KOOS4 difference of -0.2 points (early minus optional reconstruction; 95% CI -6.8 to 6.5; P = 0.96). The paper prints the same result as optional minus early: 0.2 (-6.5 to 6.8). Its P value is adjusted for baseline; recalculated from the rounded interval it is 0.95. Is that "no evidence of a difference" or "evidence of no important difference"?

```r
library(clinthresh)
read_ci(lower = -6.8, upper = 6.5, estimate = -0.2, threshold = 10)
#> Reading a published result (no test against a post hoc threshold)
#>   Estimate -0.20 (95% CI -6.80 to 6.50)
#>   Equivalence holds for symmetric bounds >= 6.80
#>   Importance holds for thresholds <= none (interval includes zero)
#>   Non-inferiority holds for margins >= 6.80
#>   Against a threshold of 10.00: Practically equivalent
```

The two strategies are practically equivalent for any bound of 6.8 KOOS4 points or more, which includes the 10-point difference the trial was powered to detect; for any threshold below 6.8 points the result is inconclusive.

## Example: planning a trial

```r
tost_ci(lower = -6.8, upper = 6.5, sesoi = 10, estimate = -0.2)  # only for a bound fixed in advance
n_equivalence(sesoi = 8, sd = 20)          # 133 per group for 80% power (alpha = 0.025 per side)
small_telescope(25, type = "paired", sd = 3.26)   # bound for replicating a 25-athlete crossover: 1.04 cm
```

The last line uses the caffeine and squat jump study of Bloms et al. (25 athletes) and the SD of the paired differences in its replication (3.26 cm; references 23 and 24).

## The five patterns

Every test defaults to alpha = 0.025 per one-sided test, so zero, clinical importance, equivalence and non-inferiority are all judged with the 95% interval a paper prints (the CONSORT convention for equivalence and non-inferiority trials). With one error rate, a result that is equivalent within a bound is always non-inferior at a margin of the same size, and the five patterns cannot overlap. Set `alpha = 0.05` to reproduce bioequivalence or TOSTER defaults (90% interval). `classify_ci()` places an interval in one of five patterns:

1. **Clinically important**: the whole interval lies beyond a bound.
2. **Real, importance unclear**: excludes zero but crosses a bound.
3. **Real but trivial**: excludes zero and stays inside the bounds.
4. **Practically equivalent**: includes zero and stays inside the bounds.
5. **Inconclusive**: includes zero and crosses a bound.

## Caveats

Results computed from summary statistics are approximations (the standard error is recovered from a rounded confidence interval). Thresholds depend on population, anchor and method; check the source in `mcid_reference` before using one, and justify your threshold before you look at the data. With raw data, the [TOSTER](https://cran.r-project.org/package=TOSTER) package offers a fuller set of equivalence tests.

## Contributing thresholds

The reference table is meant to grow. Open an issue or pull request with the instrument, population, value, method and a citation with DOI. Each row is checked against its source before it is added.

## Citation

If you use the package or the app, please cite both the review and the software:

```r
citation("clinthresh")
```

Papadakis Z. Statistically significant, clinically meaningful, or neither? Clinical thresholds and equivalence testing in sports medicine rehabilitation. *Curr Phys Med Rehabil Rep*. Accepted for publication.

Papadakis Z. clinthresh: clinical thresholds, equivalence tests and replicability tools for sports medicine research. R package version 0.2.4. 2026. https://doi.org/10.5281/zenodo.24022248

## Worked examples

The data, analysis plan, code and output for the worked examples in the review are on the Open Science Framework: https://doi.org/10.17605/OSF.IO/ZQM24

## References

Each entry starts with the part of the package or app that it supports.

### Methods behind the calculations

1. **Equivalence test (two one-sided tests).** Schuirmann DJ. A comparison of the two one-sided tests procedure and the power approach for assessing the equivalence of average bioavailability. J Pharmacokinet Biopharm. 1987;15(6):657–80. https://doi.org/10.1007/BF01068419
2. **Equivalence and minimum-effect tests against a smallest effect of interest; sample size for equivalence.** Lakens D. Equivalence tests: a practical primer for t tests, correlations, and meta-analyses. Soc Psychol Personal Sci. 2017;8(4):355–62. https://doi.org/10.1177/1948550617697177
3. **Non-inferiority tests and sample sizes; the 95% CI (one-sided alpha 0.025) as the default.** Piaggio G, Elbourne DR, Pocock SJ, Evans SJW, Altman DG; CONSORT Group. Reporting of noninferiority and equivalence randomized trials: extension of the CONSORT 2010 statement. JAMA. 2012;308(24):2594–604. https://doi.org/10.1001/jama.2012.87802
4. **Reading mode: the smallest bound for which equivalence holds.** Neuhäuser M. An equivalence test based on n and p. J Mod Appl Stat Methods. 2010;9(1):304–7. https://doi.org/10.22237/jmasm/1272688140
5. **Standard error recovered from a published confidence interval.** Altman DG, Bland JM. How to obtain the P value from a confidence interval. BMJ. 2011;343:d2304. https://doi.org/10.1136/bmj.d2304
6. **Two groups with unequal variances.** Welch BL. The generalization of ‘Student’s’ problem when several different population variances are involved. Biometrika. 1947;34(1–2):28–35. https://doi.org/10.1093/biomet/34.1-2.28
7. **95% CI of a difference between two proportions (web app).** Newcombe RG. Interval estimation for the difference between independent proportions: comparison of eleven methods. Stat Med. 1998;17(8):873–90. [https://doi.org/10.1002/(SICI)1097-0258(19980430)17:8&lt;873::AID-SIM779&gt;3.0.CO;2-I](https://doi.org/10.1002/%28SICI%291097-0258%2819980430%2917:8%3C873::AID-SIM779%3E3.0.CO%3B2-I)
8. **95% CI of a single proportion, also used inside the Newcombe interval.** Wilson EB. Probable inference, the law of succession, and statistical inference. J Am Stat Assoc. 1927;22(158):209–12. https://doi.org/10.1080/01621459.1927.10502953
9. **95% CI of the risk ratio, log method (web app).** Katz D, Baptista J, Azen SP, Pike MC. Obtaining confidence intervals for the risk ratio in cohort studies. Biometrics. 1978;34(3):469–74. https://doi.org/10.2307/2530610
10. **Smallest worthwhile change and standard error of measurement.** Hopkins WG. Measures of reliability in sports medicine and science. Sports Med. 2000;30(1):1–15. https://doi.org/10.2165/00007256-200030010-00001
11. **Minimal detectable change, and how it differs from minimal important change.** de Vet HCW, Terwee CB, Ostelo RW, Beckerman H, Knol DL, Bouter LM. Minimal changes in health status questionnaires: distinction between minimally detectable change and minimally important change. Health Qual Life Outcomes. 2006;4:54. https://doi.org/10.1186/1477-7525-4-54
12. **Small-telescopes bound for replication studies.** Simonsohn U. Small telescopes: detectability and the evaluation of replication results. Psychol Sci. 2015;26(5):559–69. https://doi.org/10.1177/0956797614567341
13. **Why a non-significant result is not read as “no difference”.** Altman DG, Bland JM. Absence of evidence is not evidence of absence. BMJ. 1995;311(7003):485. https://doi.org/10.1136/bmj.311.7003.485
14. **Why replication tools are included: replicability in sports and exercise science.** Murphy J, Caldwell AR, Mesquida C, Ladell AJM, Encarnación-Martínez A, Tual A, et al. Estimating the replicability of sports and exercise science research. Sports Med. 2025;55(10):2659–79. Correction: 2025;55(10):2681–3. https://doi.org/10.1007/s40279-025-02201-w

### Studies used as worked examples

15. **Example 1.** Lamo-Espinosa JM, Mariscal G, Gómez-Álvarez J, San-Julián M. Efficacy and safety of arthroscopy in femoroacetabular impingement syndrome: a systematic review and meta-analysis of randomized clinical trials. Sci Rep. 2025;15(1):7775. https://doi.org/10.1038/s41598-025-91788-1
16. **Example 2.** Pringels L, Capelleman R, Van den Abeele A, Burssens A, Planckaert G, Wezenbeek E, et al. Effectiveness of reducing tendon compression in the rehabilitation of insertional Achilles tendinopathy: a randomised clinical trial. Br J Sports Med. 2025;59(9):640–50. https://doi.org/10.1136/bjsports-2024-109138
17. **Examples 3 and 7.** Bensa A, Fattini Fellini G, Boffa A, Grassi A, Samuelsson K, Filardo G. Platelet-rich plasma accelerates the return to sport in athletes with acute muscle injuries: a systematic review and statistical fragility index-based meta-analysis of randomized controlled trials. Sports Med Open. 2026;12(1):55. https://doi.org/10.1186/s40798-026-01017-w
18. **Example 4 (KANON).** Frobell RB, Roos EM, Roos HP, Ranstam J, Lohmander LS. A randomized trial of treatment for acute anterior cruciate ligament tears. N Engl J Med. 2010;363(4):331–42. https://doi.org/10.1056/NEJMoa0907797
19. **Example 5 (UKSTAR).** Costa ML, Achten J, Marian IR, Dutton SJ, Lamb SE, Ollivere B, et al. Plaster cast versus functional brace for non-surgical treatment of Achilles tendon rupture (UKSTAR): a multicentre randomised controlled trial and economic evaluation. Lancet. 2020;395(10222):441–8. [https://doi.org/10.1016/S0140-6736(19)32942-3](https://doi.org/10.1016/S0140-6736%2819%2932942-3)
20. **Example 5, non-inferiority margin.** Westin O, Sjögren T, Svedman S, Horvath A, Hamrin Senorski E, Samuelsson K, et al. Treatment of acute Achilles tendon rupture – a multicentre, non-inferiority analysis. BMC Musculoskelet Disord. 2020;21(1):358. Correction: 2021;22(1):193. https://doi.org/10.1186/s12891-020-03320-3
21. **Example 6.** Hamilton B, Tol JL, Almusa E, Boukarroum S, Eirale C, Farooq A, et al. Platelet-rich plasma does not enhance return to play in hamstring injuries: a randomised controlled trial. Br J Sports Med. 2015;49(14):943–50. https://doi.org/10.1136/bjsports-2015-094603
22. **Personal observations (chronic kidney disease).** Papadakis Z, Grandjean PW, Forsse JS. Effects of acute exercise on cardiac autonomic response and recovery in non-dialysis chronic kidney disease patients. Res Q Exerc Sport. 2023;94(3):812–25. https://doi.org/10.1080/02701367.2022.2057401
23. **Small-telescopes example: the original caffeine study.** Bloms LP, Fitzgerald JS, Short MW, Whitehead JR. The effects of caffeine on vertical jump height and execution in collegiate athletes. J Strength Cond Res. 2016;30(7):1855–61. https://doi.org/10.1519/JSC.0000000000001280
24. **Opening values for a paired design and for the SWC (squat jump, caffeine minus placebo).** Papadakis Z, Murphy J. Is the ergogenic effect of caffeine on vertical jump height replicable? A preregistered randomized crossover replication in collegiate athletes. Nutrients. 2026;18(24):4189. https://doi.org/10.3390/nu18244189

The source and DOI of each published threshold are in the threshold table (`mcid_reference`).

## License

MIT
