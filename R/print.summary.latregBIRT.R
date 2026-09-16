#' @export
#' @method print summary.latregBIRT
print.summary.latregBIRT=function(x, digits=3, ...){

  print(round(unclass(x), digits), ...)
}
