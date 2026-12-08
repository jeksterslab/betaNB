#' Bias Corrected and Accelerated Confidence Intervals
#'
#' A limit whose probability is undefined is `NA`, for example, when every
#' draw is on one side of the estimate (`z0` is infinite).
#'
#' @author Ivan Jacob Agaloos Pesigan
#'
#' @param thetahatstar Numeric vector.
#'   Sampling distribution.
#' @param thetahat Numeric.
#'   Parameter estimate.
#' @param probs Numeric vector.
#'   Vector of probabilities.
#' @param z0 Numeric.
#' @param z1 Numeric vector
#'   with length equal to two times the length of alpha.
#' @param acceleration Numeric.
#' @return Returns a matrix of estimates, standard errors,
#'   number of replications, and confidence intervals.
#'
#' @family Confidence Intervals Functions
#' @keywords nBootstrap ci internal
#' @noRd
.BCACI <- function(thetahatstar,
                   thetahat,
                   probs,
                   z0,
                   z1,
                   acceleration) {
  thetahatstar <- as.vector(x = thetahatstar)
  thetahatstar <- thetahatstar[stats::complete.cases(thetahatstar)]
  # type 7 quantiles in C++ (the arithmetic of stats::quantile())
  bca_probs <- .BCAProbs(
    z0 = z0,
    z1 = z1,
    acceleration = acceleration
  )
  ci <- rep(x = NA_real_, times = length(x = bca_probs))
  # .Quantile() stops at a missing probability
  ok <- !is.na(x = bca_probs)
  ci[ok] <- .Quantile(
    x = thetahatstar,
    probs = bca_probs[ok]
  )
  .CIFormat(
    thetahatstar = thetahatstar,
    thetahat = thetahat,
    probs = probs,
    ci = ci
  )
}
