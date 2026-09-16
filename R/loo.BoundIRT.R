#' @export
loo <- function(x, ...) {
  UseMethod("loo")
}

#' @export
#' @method loo BoundIRT
loo.BoundIRT=function(x,marginal=TRUE,nquad=15,silent=FALSE, ...){
  ll = loglikBIRT(x,marginal=marginal,nquad=nquad,silent=silent)
  return(loo::loo(ll,...))
}
