#' @export
#' @method summary latregBIRT
summary.latregBIRT=function(object, pars=NULL, prob=c(.025,.25,.50,.75,.975), ...){
  if (!inherits(object, "latregBIRT")) {
         stop("object provided has to be an object of class 'latregBIRT'.")
  }
  if(is.null(pars)) pars=colnames(object$samples)
  else{
    if(inherits(pars,"formula")) pars=list(pars)
    if(!all(sapply(pars, inherits, "formula"))) stop("'pars' need to be specified as formula")
  }
  pars=as.character(pars)
  if (!is.numeric(prob)) stop("'prob' need to be numeric")
  if(any(prob < 0 | prob > 1)) stop("'prob' need to be between 0 and 1")
  if(any(diff(prob) <= 0)) stop("'prob' need to be strictly increasing")
  if(any(!(pars%in%colnames(object$samples)))) stop("error in specification of 'pars'")
  output=rbind(object$output[,pars,drop=FALSE],apply(object$samples[,pars,drop=FALSE],2,stats::quantile,prob=prob))
  if(length(prob)==1) rownames(output)[3]=paste0(prob*100,"%")
  class(output)="summary.latregBIRT"
  return(output)
}
