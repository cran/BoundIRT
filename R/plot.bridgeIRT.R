#' @export
#' @method plot bridgeBIRT
plot.bridgeBIRT=function(x, xlab="iteration", ylab="marginal log-likelihood", type="l", ...){

  log_ml=log(x$r1_hist)+x$l_star
  plot(log_ml,xlab=xlab, ylab=ylab,type=type,...)

}

