## ---- test-betaNB-wild-scale-dot
lapply(
  X = 1,
  FUN = function(i, text) {
    testthat::skip_on_cran()
    testthat::test_that(
      desc = paste(text, "rejects an unknown type"),
      code = {
        testthat::expect_error(
          object = betaNB:::.WildScale(
            h = c(0.2, 0.3, 0.5),
            k = 2,
            df = 1,
            type = "hc9"
          ),
          regexp = "must be one of"
        )
      }
    )
  },
  text = "test-betaNB-wild-scale-dot"
)
