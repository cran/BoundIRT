#' @export
waic <- function(x, ...) {
  UseMethod("waic")
}

#' @export
#' @method waic BoundIRT
waic.BoundIRT=function(x,marginal=TRUE,nquad=15,silent=FALSE, ...){
  ll = loglikBIRT(x,marginal=marginal,nquad=nquad,silent=silent)
  return(loo::waic(ll,...))
}
