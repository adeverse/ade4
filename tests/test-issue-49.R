values <- c(-1, rep(0, 19), 1)

p <- vapply(seq_along(values), function(i) {
  ade4::as.randtest(
    sim = values[-i],
    obs = values[i],
    alter = "two-sided"
  )$pvalue
}, numeric(1))

stopifnot(all.equal(p[c(1, length(p))], c(2 / 21, 2 / 21)))
stopifnot(all(p[-c(1, length(p))] == 1))
stopifnot(mean(p < 0.05) == 0)

p <- vapply(seq_along(values), function(i) {
  ade4::as.krandtest(
    sim = matrix(values[-i], ncol = 1),
    obs = values[i],
    alter = "two-sided"
  )$pvalue
}, numeric(1))

stopifnot(all.equal(p[c(1, length(p))], c(2 / 21, 2 / 21)))
stopifnot(all(p[-c(1, length(p))] == 1))
stopifnot(mean(p < 0.05) == 0)
