#' @export
#' @method print bridgeBIRT
print.bridgeBIRT=function(x, digits=5, ...){
  xx=sapply(x,round,digits)
  print(xx[1], ...)
}
