#' @export
#' @method plot latregBIRT
plot.latregBIRT=function(x, pars=NULL, ask=TRUE, ...){
  if(is.null(pars)) pars=colnames(x$samples)
  else{
    if(inherits(pars,"formula")) pars=list(pars)
    if(!all(sapply(pars, inherits, "formula"))) stop("'pars' need to be specified as formula")
  }
  pars=as.character(pars)
  if(any(!(pars%in%colnames(x$samples)))) stop("error in specification of 'pars'")

  if(length(pars)>1) old=graphics::par(mfrow=c(2,2),ask=ask)
  if(length(pars)==1) old=graphics::par(mfrow=c(1,2),ask=ask)

  for(i in 1:ncol(x$samples[,pars,drop=FALSE])){
    graphics::hist(x$samples[,pars],main=pars[i],xlab="samples")
    stats::qqnorm(x$samples[,pars],main=pars[i])
  }
  graphics::par(old)
}
