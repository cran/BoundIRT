#' @export
#' @method print bridgeBIRT
print.bridgeBIRT=function(x, digits=3, ...){
  xx=sapply(x,round,digits)
  print(xx[1], ...)
}
