## ---- test-betaNB-ci
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)
    set.seed(seed = 42)
    n <- 60
    x1 <- stats::rnorm(n = n)
    x2 <- stats::rnorm(n = n)
    e <- stats::rnorm(n = n)
    # y and x2 have no partial relation in the sample: every draw of a
    # squared effect size of x2 is larger than its estimate
    data <- data.frame(
      y = 0.5 * x1 + stats::resid(object = stats::lm(formula = e ~ x1 + x2)),
      x1 = x1,
      x2 = x2
    )
    nb <- NB(
      object = stats::lm(formula = y ~ x1 + x2, data = data),
      R = 200L,
      seed = 42
    )
    testthat::test_that(
      desc = paste(text, "an undefined bca interval is NA, the others stay"),
      code = {
        for (Fun in list(PCorNB, DeltaRSqNB, FSqNB)) {
          out <- Fun(object = nb, alpha = 0.05)
          ci <- stats::confint(object = out, level = 0.95, type = "bca")
          testthat::expect_true(object = all(is.na(x = ci["x2", ])))
          testthat::expect_false(object = anyNA(x = ci["x1", ]))
          testthat::expect_output(
            object = print(x = summary(object = out, type = "bca"))
          )
          for (type in c("pc", "bc")) {
            testthat::expect_false(
              object = anyNA(
                x = stats::confint(object = out, level = 0.95, type = type)
              )
            )
          }
        }
      }
    )
    testthat::test_that(
      desc = paste(text, "signed effect sizes keep their bca intervals"),
      code = {
        testthat::expect_false(
          object = anyNA(
            x = stats::confint(
              object = SCorNB(object = nb, alpha = 0.05),
              level = 0.95,
              type = "bca"
            )
          )
        )
        out <- SCorSqNB(object = nb, level = 0.95, type = "bca")
        testthat::expect_false(object = anyNA(x = out))
        testthat::expect_equal(object = out["x2", "lower"], expected = 0)
      }
    )
  },
  text = "test-betaNB-ci"
)
