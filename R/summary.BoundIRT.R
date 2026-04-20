#' @export
#' @method summary BoundIRT
summary.BoundIRT=function(object, ...){
  rstan::summary(object$mcmc, ...)
}
