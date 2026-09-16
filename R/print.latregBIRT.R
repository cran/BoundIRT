#' @export
#' @method print latregBIRT
print.latregBIRT=function(x, digits=3, ...){
  print(round(x$output, digits), ...)
}
