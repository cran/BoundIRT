#' @export
#' @method print summary.repBIRT
print.summary.repBIRT=function(x, digits=3, ...){

  print(round(unclass(x), digits), ...)
}
