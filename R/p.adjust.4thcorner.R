p.adjust.4thcorner <- function(x, p.adjust.method.G = p.adjust.methods, p.adjust.method.D = p.adjust.methods, p.adjust.D = c("global", "levels")){

  if(!inherits(x, "4thcorner") & !inherits(x, "4thcorner.rlq"))
    stop("x must be of class '4thcorner' or '4thcorner.rlq'")
  
  p.adjust.D <- match.arg(p.adjust.D)
  p.adjust.method.D <- match.arg(p.adjust.method.D)
  p.adjust.method.G <- match.arg(p.adjust.method.G)

  ## for objects created by fourthcorner, fourthcorner2 or fourthcorner.rlq
  x$tabG$adj.pvalue <- stats::p.adjust(x$tabG$pvalue, method=p.adjust.method.G)
  x$tabG$adj.method <- p.adjust.method.G

  ## tabD and tabD2 (i.e. not fourthcorner2)
  if(!inherits(x, "4thcorner.rlq")){
    if(p.adjust.D == "global"){
      x$tabD$adj.pvalue <- stats::p.adjust(x$tabD$pvalue, method=p.adjust.method.D)
      x$tabD2$adj.pvalue <- stats::p.adjust(x$tabD2$pvalue, method=p.adjust.method.D)
      x$tabD$adj.method <- x$tabD2$adj.method <- p.adjust.method.D
    }
    
    if(p.adjust.D == "levels"){
      x <- .adjust.4thcorner.levels(x, p.adjust.method.D)
    }
    
  }

  return(x)

}

## Adjust within each pair of variables (Legendre et al. 1997).
.adjust.4thcorner.levels <- function(x, method){
  ## Match the order of the expanded R and Q columns in tabD and tabD2.
  groups <- expand.grid(R = x$assignR, Q = x$assignQ)
  adjust <- function(p) stats::p.adjust(p, method = method)
  x$tabD$adj.pvalue <- stats::ave(x$tabD$pvalue, groups$R, groups$Q, FUN = adjust)
  x$tabD2$adj.pvalue <- stats::ave(x$tabD2$pvalue, groups$R, groups$Q, FUN = adjust)
  x$tabD$adj.method <- x$tabD2$adj.method <- paste(method, "by levels")
  x
}
