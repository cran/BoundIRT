#' @export
#' @method summary BoundIRT
summary.BoundIRT=function(object, ...){
  output=rstan::summary(object$mcmc, ...)
  class(output)="summary.BoundIRT"
  return(output)
}
