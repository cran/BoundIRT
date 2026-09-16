#' @export
mcmc <- function(x, ...) {
  UseMethod("mcmc")
}

#' @export
#' @method mcmc BoundIRT
mcmc.BoundIRT=function(x,...){
  return(x$mcmc)
}
