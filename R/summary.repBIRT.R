#' @export
#' @method summary repBIRT
summary.repBIRT=function(object, items=NULL, probs=c(.025,.25,.50,.75,.975), ...){
  if(!inherits(object, "repBIRT")) {
    stop("object provided has to be an object of class 'repBIRT'.")
  }
  nit=object$nit
  if(is.null(items)) items=1:nit
  if(!is.numeric(items)) stop("'items' need to be numeric")
  if(any(items<1) | any(items>nit)) stop("invalid 'items' argument")
  if(!is.numeric(probs)) stop("'probs' need to be numeric")
  if(any(probs < 0 | probs > 1)) stop("'probs' need to be between 0 and 1")
  if(any(diff(probs) <= 0)) stop("'probs' need to be strictly increasing")

  rep_means=apply(object$z_rep[,,items,drop=FALSE],c(1,3),mean)
  colnames(rep_means)=paste0("item",items)

  output=rbind(mean=apply(rep_means,2,mean),sd=apply(rep_means,2,stats::sd),
               apply(rep_means,2,stats::quantile,probs=probs))
  if(length(probs)==1) rownames(output)[3]=paste0(probs*100,"%")

  class(output)="summary.repBIRT"
  return(output)
}
