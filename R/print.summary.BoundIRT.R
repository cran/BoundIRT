#' @export
#' @method print summary.BoundIRT
print.summary.BoundIRT=function(x, digits=3, ...,what=c('all')){
  if(what=="all") print(round(x$summary,digits),...)
  if(what=="separate") print(round(x$c_summary,digits),...)
}
