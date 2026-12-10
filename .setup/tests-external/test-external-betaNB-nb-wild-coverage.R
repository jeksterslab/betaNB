## ---- test-external-betaNB-nb-wild-coverage
lapply(
  X = 1,
  FUN = function(i, text) {
    message(text)
    # wild-validation.R in .setup/scripts/ defines validation_request
    testthat::skip_if_not(
      condition = exists(x = "validation_request"),
      message = "run with .setup/scripts/wild-validation.R"
    )
    request <- validation_request
    print(x = .WildValidationRun(
      config = request$config,
      output = request$output,
      taskids = request$taskids,
      repids = request$repids
    ))
  },
  text = "test-external-betaNB-nb-wild-coverage"
)
