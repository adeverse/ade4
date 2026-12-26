library(ade4)

## Changing units should preserve both the standardised data and the axes.
x <- data.frame(a = c(-1, -1, 1, 1), b = c(-1, 1, -1, 1))
w <- c(1, 2, 3, 4) / 10
ref <- dudi.pca(x, row.w = w, scannf = FALSE)
for (unit in c(1e-10, 1e-200, 1e200)) {
    y <- x
    y$b <- y$b * unit
    fit <- dudi.pca(y, row.w = w, scannf = FALSE)
    stopifnot(fit$rank == ref$rank,
              all.equal(fit$eig, ref$eig),
              all.equal(fit$tab, ref$tab),
              all.equal(fit$norm[2] / unit, ref$norm[2]),
              all.equal(as.vector(scalewt(y, wt = w)), as.vector(scalewt(x, wt = w))))
}

## Rounding in the weighted mean must not turn a constant into a new axis.
constant <- data.frame(a = 1:7, b = rep(0.1, 7))
fit <- dudi.pca(constant, scannf = FALSE, nf = 1)
stopifnot(fit$rank == 1, fit$norm[2] == 1)
uncentred <- dudi.pca(constant, center = FALSE, scannf = FALSE)
stopifnot(all.equal(uncentred$tab$b, rep(1, 7)))
