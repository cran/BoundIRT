#' @export
#' @method plot repBIRT
plot.repBIRT=function(x,items=1,...){
  if(!inherits(x, "repBIRT")) {
    stop("object provided has to be an object of class 'repBIRT'.")
  }
  nit=x$nit
  if(!is.numeric(items)) stop("'items' need to be numeric")
  if(any(items<1) | any(items>nit)) stop("invalid 'items' argument")

  plots=list()
  for(i in items){
    ind=!is.na(x$z[,i])
    pl=bayesplot::ppc_dens_overlay(x$z[ind,i],x$z_rep[,ind,i],...)
    print(pl)
    plots[[paste0("item",i)]]=pl
  }
  invisible(if(length(items)==1) plots[[1]] else plots)
}
