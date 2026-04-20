#' @export
#' @method coef BoundIRT
coef.BoundIRT=function(object,sd=FALSE, ...){
  if(sd) ind=1:ncol(object$output)
  else ind=seq(1,ncol(object$output),by=2)
  return(object$output[,ind])
}
