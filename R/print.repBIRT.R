#' @export
#' @method print repBIRT
print.repBIRT=function(x, digits=3, ...){
  cap_first=function(s) paste0(toupper(substr(s,1,1)),substr(s,2,nchar(s)))

  cat("Replicated datasets for posterior predictive checking\n\n")
  cat("Model:        ",cap_first(x$model)," Bounded Continuous IRT model",sep="")
  if(x$inflated=="zero" | x$inflated=="one") cat(" with ",cap_first(x$inflated),"-inflation",sep="")
  if(x$inflated=="both") cat(" with both Zero- and One-inflation")
  cat("\n")
  cat("Replications: ",dim(x$z_rep)[1],"\n",sep="")
  cat("Persons:      ",x$N,"\n",sep="")
  cat("Items:        ",x$nit,"\n\n",sep="")
  cat("Use summary() for per-item replication statistics, or plot() for posterior predictive density overlays.\n")

  invisible(x)
}
