#' @export
bridgeBIRT <- function(x, ...) {
  UseMethod("bridgeBIRT")
}

#' @export
#' @method bridgeBIRT BoundIRT
bridgeBIRT.BoundIRT=function(x,niter=10000,tol=1e-7,silent=FALSE,...){

  inflated=x$inflated

  if(inflated=="none") output0=bridgeBIRTno(x,niter,tol,silent)
  else output0=bridgeBIRTinf(x,niter,tol,silent)
  r1=rev(output0$r1_hist)[1]
  log_ml=log(r1)+output0$l_star
  output=append(output0,list(log_ml=log_ml),after=0)
  output=append(output,list(r1=r1),after=1)

  output=output[c(1,4,2,3)]
  class(output)="bridgeBIRT"
  return(output)
}

