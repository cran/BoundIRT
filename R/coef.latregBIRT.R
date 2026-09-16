#' @export
#' @method coef latregBIRT
coef.latregBIRT=function(object, ...){
  return(t(object$output[1,,drop=FALSE]))
}
