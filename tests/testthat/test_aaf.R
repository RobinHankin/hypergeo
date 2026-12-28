test_that("test suite aaf", {

## Points outside the unit disc, at which the power series does not
## converge.  The continued fraction does not converge here either, and
## should not be used.

expect_true(abs(hypergeo(1/2, 1/2, 1, 3+2i) - (0.647470042384 + 0.513276715116i)) < 1e-4)

## Here the first element is so close to the unit circle that no series
## converges, which affects the other elements too.
z <- c(0.99+0.2i, 2+1i, -1+1i, -40)
jj <- suppressWarnings(hypergeo(1, 1, 2, z))  # "series not converged"
expect_true(all(abs(jj + log(1-z)/z) < 1e-4))

} )
