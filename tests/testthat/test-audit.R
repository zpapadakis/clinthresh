test_that("proportion_reaching counts final scores and change scores", {
  x <- c(1, 2, 2, 3, 4, 6)
  expect_equal(proportion_reaching(x, 3, higher_is_better = FALSE, type = "final")$responders, 4)
  expect_warning(p <- proportion_reaching(x, 3, higher_is_better = FALSE), "final")
  expect_equal(p$responders, 0)
  expect_equal(proportion_reaching(x, 3, type = "final")$responders, 3)
  expect_silent(p <- proportion_reaching(c(-3, -2, 1, 0), -2, higher_is_better = FALSE))
  expect_equal(p$responders, 2)
  expect_error(proportion_reaching(x, NA_real_), "threshold")
})

test_that("the plot can leave out the TOST P value", {
  skip_if_not_installed("ggplot2")
  k <- tost_ci(-6.8, 6.5, sesoi = 8, estimate = -0.2)
  expect_match(plot_equivalence(k)$data$txt, "TOST P")
  expect_equal(plot_equivalence(k, show_p = FALSE)$data$txt, "Practically equivalent")
})

test_that("the estimate check allows for the decimals that were printed", {
  expect_warning(tost_ci(1.0, 3.0, sesoi = 2, estimate = 2.3), "middle")
  expect_silent(tost_ci(1, 3, sesoi = 2, estimate = 2.3, decimals = 0))
  expect_silent(tost_ci(1, 4, sesoi = 2, estimate = 2))
  expect_warning(tost_ci(1, 4, sesoi = 2, estimate = 2, decimals = 1), "ratio")
  expect_warning(read_ci(-4, 1, estimate = -1, decimals = 1), "middle")
})

test_that("power_equivalence checks its inputs", {
  expect_error(power_equivalence(50, -0.5, 1), "sesoi")
  expect_error(power_equivalence(1, 0.5, 1), "at least 2")
  expect_error(power_equivalence(50, 0.5, 0), "sd")
  expect_error(power_equivalence(50, 0.5, 1, alpha = 0.7), "alpha")
})
