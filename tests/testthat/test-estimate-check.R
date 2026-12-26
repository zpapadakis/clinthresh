test_that("an estimate outside the interval is an error", {
  expect_error(tost_ci(-1, 2, sesoi = 1, estimate = 2.5), "outside")
  expect_error(read_ci(-1, 2, estimate = -1.2), "outside")
})

test_that("an estimate far from the middle gives a warning, and the limits decide", {
  expect_warning(r <- tost_ci(-0.37, 1.73, sesoi = 0.4, estimate = 1.5), "not near the middle")
  expect_equal(r$pattern, "Inconclusive")
  expect_true(all(is.na(c(r$p_nhst, r$p_tost, r$p_lower, r$p_upper, r$p_min_effect_above))))
  expect_match(report_sentence(r), "P not given")
  expect_output(print(r), "P not given")
  expect_warning(x <- read_ci(-0.37, 1.73, estimate = 1.5), "not near the middle")
  expect_true(is.na(x$importance_holds_for))
})

test_that("numbers that look like a ratio are recognized", {
  expect_warning(tost_ci(0.58, 0.97, sesoi = 0.2, estimate = 0.75), "ratio")
  expect_warning(read_ci(1.2, 4.8, estimate = 2.4), "ratio")
})

test_that("ordinary rounding does not trigger the check", {
  expect_silent(tost_ci(-6.8, 6.5, sesoi = 8, estimate = -0.2))
  expect_silent(tost_ci(-4.9, 2.1, sesoi = 8, estimate = -1.38))
  expect_silent(read_ci(4.92, 10.17, 7.54))
  expect_silent(read_ci(10, 21, 15))
})

test_that("a 90% or 99% interval is converted to the 95% interval before judging zero", {
  r <- tost_ci(0.1, 5, sesoi = 8, level = 0.90)
  expect_equal(round(r$ci_95, 2), c(-0.37, 5.47))
  expect_equal(r$pattern, "Practically equivalent")
  x <- read_ci(0.1, 5, threshold = 8, level = 0.90)
  expect_equal(x$ci_95, r$ci_95)
  expect_true(is.na(x$importance_holds_for))
  expect_equal(read_ci(0.1, 5, level = 0.90, df = 20)$ci_95, tost_ci(0.1, 5, 8, level = 0.90, df = 20)$ci_95)
  expect_equal(tost_ci(-0.1, 5, sesoi = 8, level = 0.99)$pattern, "Real but trivial")
})

test_that("a limit exactly on the threshold agrees with the reported range", {
  expect_equal(classify_ci(-6.8, 6.5, 6.8), "Practically equivalent")
  expect_match(classify_ci(6.54, 14.76, 6.54), "^Clinically important")
  expect_match(classify_ci(-3, -1.2, 1.2), "below the lower bound")
  expect_true(tost_ci(-6.8, 6.5, sesoi = 6.8)$equivalent)
})

test_that("impossible inputs are refused", {
  expect_error(tost_ci(-1, 1, 2, df = 0), "df")
  expect_error(tost_ci(-1, NA, 2))
  expect_error(tost_ci(-1, Inf, 2))
  expect_error(tost_means(1, 0, 10, 2, 1, 10, sesoi = 1), "sd1")
  expect_error(tost_means(1, 1, 10.5, 2, 1, 10, sesoi = 1), "n1")
  expect_error(tost_prop(11, 10, 1, 10, sesoi = 5), "exceed")
  expect_error(tost_prop(1.5, 10, 1, 10, sesoi = 5), "x1")
  expect_error(n_equivalence(8, 0), "sd")
  expect_error(n_noninferiority(8, 20, true_diff = -9), "no sample size")
  expect_error(swc(sd = -1), "sd")
  expect_error(small_telescope(2), "n")
  expect_error(proportion_reaching(NA_real_, 1), "no values")
})
