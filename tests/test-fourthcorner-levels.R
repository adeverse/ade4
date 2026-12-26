library(ade4)
data(aviurba)
set.seed(47)

## Within each habitat/trait pair, adjust all combinations of its levels.
check.levels <- function(x) {
    for (tab in list(x$tabD, x$tabD2)) {
        raw <- matrix(tab$pvalue, nrow = length(x$assignR))
        adj <- matrix(tab$adj.pvalue, nrow = nrow(raw))
        for (i in unique(x$assignR)) {
            for (j in unique(x$assignQ)) {
                p <- raw[x$assignR == i, x$assignQ == j]
                observed <- adj[x$assignR == i, x$assignQ == j]
                stopifnot(all.equal(c(observed), p.adjust(c(p), "holm")))
            }
        }
    }
}

habitat <- aviurba$mil[, c("farms", "veg.cover")]
traits <- aviurba$traits[, c("feed.hab", "breeding")]
fit <- fourthcorner(habitat, aviurba$fau, traits, nrepet = 49, modeltype = 2,
                    p.adjust.method.D = "holm", p.adjust.D = "levels")
check.levels(fit)
raw <- p.adjust.4thcorner(fit, p.adjust.method.D = "none")
check.levels(p.adjust.4thcorner(raw, p.adjust.method.D = "holm", p.adjust.D = "levels"))

coa <- dudi.coa(aviurba$fau, scannf = FALSE, nf = 2)
r <- dudi.hillsmith(habitat, row.w = coa$lw, scannf = FALSE, nf = 2)
q <- dudi.hillsmith(traits, row.w = coa$cw, scannf = FALSE, nf = 2)
axes <- rlq(r, coa, q, scannf = FALSE, nf = 2)
check.levels(fourthcorner.rlq(axes, nrepet = 49, modeltype = 2, typetest = "R.axes",
                              p.adjust.method.D = "holm", p.adjust.D = "levels"))
