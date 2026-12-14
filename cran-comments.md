## Release summary

This is a minor update (1.0.7 -> 1.1.0).

- New functions: `FSqNB()` and `SCorSqNB()`.
- The wild bootstrap in `NB()` (`type = "wild"`), modified percentile intervals and adjusted differences in `DeltaRSqNB()`, and selective standardization through `std_y` and `std_x`.
- The bootstrap and the effect sizes are computed in C++.
- The `thetahatstar` and `jackknife` elements are now matrices.
- No exported function was removed or renamed.

## Test environments

- Linux (x86_64-pc-linux-gnu, Apptainer image), R 4.6.2: `R CMD check --as-cran` of a local build of the source (2026-12-13), Status: 2 NOTEs (see below). Without the suggested packages (`_R_CHECK_DEPENDS_ONLY_=true`): Status OK.
- win-builder (2026-12-13): R-devel (2026-12-12 r91071), R 4.6.2, and R 4.5.3: Status OK.
- GitHub Actions (builds of 2026-12-13): Ubuntu (R-devel, R-release, and the four releases before it; R-devel and R-release on arm64 too), Windows (R-release, also on arm64, and the release before it), and macOS (R-devel and R-release): all pass.
- R-hub containers (2026-12-13): ubuntu-release, ubuntu-next, ubuntu-gcc16, ubuntu-clang, nosuggests, donttest; rchk, gcc-asan, clang-asan, clang-ubsan, valgrind, m1-san; atlas, blis, mkl; clang23, lto, vnu, gcc16, nold, debian-clang: all pass.

## R CMD check results

Linux (above): 0 errors | 0 warnings | 2 notes.

- Compilation flags (`-Wdate-time`, `-Werror=format-security`, `-Wformat`): they come from the distribution's R build, not from the package's `Makevars`.
- HTML validation skipped: no `tidy` in the test environment.

win-builder: OK.

## Reverse dependencies

betaDelta, betaMC, and betaSandwich Suggest betaNB (`tools::package_dependencies(reverse = TRUE)`, 2026-12-09). None of them calls betaNB in code, tests, or vignettes.
I checked their CRAN versions betaDelta 1.0.7, betaMC 1.3.4, and betaSandwich 1.0.9 with betaNB 1.1.0 installed (`R CMD check`, 2026-12-13): Status OK for all three.
