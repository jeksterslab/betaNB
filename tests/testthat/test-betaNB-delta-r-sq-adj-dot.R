## ---- test-betaNB-delta-r-sq-adj-dot
lapply(
  X = 1,
  FUN = function(i, text) {
    testthat::skip_on_cran()
    testthat::test_that(
      desc = paste(text, "needs residual degrees of freedom"),
      code = {
        testthat::expect_error(
          object = betaNB:::.DeltaRSqAdj(
            delta_rsq = 0.1,
            rsq = 0.5,
            n = 3,
            p = 2
          ),
          regexp = "degrees of freedom"
        )
      }
    )
  },
  text = "test-betaNB-delta-r-sq-adj-dot"
)
