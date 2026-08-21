#' @export
latregBIRT=function(formula,observed,latent, method=c("bayes","freq"),nboot=1000,prob=c(.025,.25,.50,.75,.975)){
  method=match.arg(method)
  missing=any(is.na(observed))

  if(!is.matrix(observed)) stop("'observed' needs to be a matrix with column names corresponding to the predictors in 'formula'")
  if( (!inherits(formula, "formula"))) stop("invalid formula, provide a formula in the form: VAR1~VAR2+VAR3+VAR4, where VAR1-VAR4 refer to either observed variables in 'observed' or latent variables in 'latent'")
  if(is.null(names(latent))) stop("'latent' should be a named list with it's named entries corresponding to the latent variables in 'formula'")
  if(is.null(colnames(observed))) stop("'observed' should have column names that correspond to the obserbed variables in 'formula'")
  if (!is.numeric(prob)) stop("'prob' need to be numeric")
  if(any(prob < 0 | prob > 1)) stop("'prob' need to be between 0 and 1")
  if(any(diff(prob) <= 0)) stop("'prob need to be strictly increasing")

  z0=latent[[1]]$z
  if(!all(sapply(latent,function(x) nrow(x$z)==nrow(z0)))) stop("latent provided are likely based on different (sub) samples, please estimate the models on the same subjects")

  theta_post0=rstan::extract(latent[[1]]$mcmc,"theta")$theta
  if(!all(sapply(latent,function(x) nrow(rstan::extract(x$mcmc,"theta")$theta)==nrow(theta_post0)))) stop("latent provided should contain the same number of posterior samples")

  n_draws=nrow(theta_post0)
  N=nrow(z0)

  lat_var=names(latent)
  observed_var=colnames(observed)

  if(!all(all.vars(formula[[2]])%in%c(lat_var,observed_var))) stop("all variables in 'formula' should correspond to the column names in matrix 'observed' or to the named entries in 'latent'")
  if(!all(all.vars(formula[[3]])%in%c(lat_var,observed_var))) stop("all variables in 'formula' should correspond to the column names in matrix 'observed' or to the named entries in 'latent'")

  nms_lat=c(lat_var[lat_var%in%all.vars(formula[[2]])],lat_var[lat_var%in%all.vars(formula[[3]])])
  nms_obs=c(observed_var[observed_var%in%all.vars(formula[[2]])],observed_var[observed_var%in%all.vars(formula[[3]])])


  npar=length(all.vars(formula[[3]]))*length(all.vars(formula[[2]]))
  npred=length(all.vars(formula[[3]]))
  ndep=length(all.vars(formula[[2]]))
  observed=observed[,nms_obs,drop=FALSE]

  if(method=="bayes"){
    ests=matrix(,nboot+1,npar)
    EAPm=sapply(latent,function(x) x$theta[,1])
    EAPs=sapply(latent,function(x) x$theta[,2])

    ind_Y_obs=observed_var[which(observed_var%in%all.vars(formula[[2]]))]
    if(length(ind_Y_obs)!=0){
      Y_obs=observed[,ind_Y_obs,drop=FALSE]
      colnames(Y_obs)=ind_Y_obs
    } else Y_obs=NULL

    ind_X_obs=observed_var[which(observed_var%in%all.vars(formula[[3]]))]
    if(length(ind_X_obs)!=0){
      X_obs=observed[,ind_X_obs,drop=FALSE]
      colnames(X_obs)=ind_X_obs
    } else X_obs=NULL

    select=1:N
    for(ii in 0:nboot){

      y=EAPm[select,,drop=FALSE]
      sds=EAPs[select,,drop=FALSE]
      r=t(apply(y,2,stats::var)/(apply(y,2,stats::var)+t(sds)^2))
      f=t(apply(y,2,stats::var)+t(sds)^2)

      eta=y
      colnames(eta)=names(latent)

      ind_X_lat=nms_lat[which(nms_lat%in%all.vars(formula[[3]]))]
      if(length(ind_X_lat)!=0){
        X_lat=eta[,ind_X_lat,drop=FALSE]
        r_X=r[,ind_X_lat,drop=FALSE]
        f_X=f[,ind_X_lat,drop=FALSE]
        colnames(X_lat)=ind_X_lat
        colnames(r_X)=ind_X_lat
      } else{
        X_lat=NULL
        r_X=NULL
        f_X=NULL
      }

      ind_Y_lat=nms_lat[which(nms_lat%in%all.vars(formula[[2]]))]
      if(length(ind_Y_lat)!=0){
        Y_lat=eta[,ind_Y_lat,drop=FALSE]
        r_Y=r[,ind_Y_lat,drop=FALSE]
        f_Y=f[,ind_Y_lat,drop=FALSE]
        colnames(Y_lat)=ind_Y_lat
        colnames(r_Y)=ind_Y_lat
      } else{
        Y_lat=NULL
        r_Y=NULL
        f_Y=NULL
      }

      all=cbind(Y_lat,Y_obs[select,,drop=FALSE],X_lat,X_obs[select,,drop=FALSE])
      r_all=cbind(r_Y,Y_obs*0+1,r_X,X_obs*0+1)
      f_all=cbind(f_Y,Y_obs*0,f_X,X_obs*0)
      r_all[is.na(r_all)]=1
      f_all[is.na(f_all)]=0

      mu=colMeans(all,na.rm=TRUE)
      corcov=matrix(0,ncol(all),ncol(all))
      mask=rep(TRUE,N)

      weights=stats::rgamma(N,1,1)
      weights=weights/sum(weights)*N
      if(ii==0) weights=rep(1,N)

      for(i in 1:ncol(all))
        for(j in 1:ncol(all)){{
          Np=N
          if(j<i){
            if(missing){
              mask <- stats::complete.cases(all[, c(i, j)])
              Np=sum(mask)
            }
            corcov[i,j]=1/(Np-1)*t(all[mask,i]-mu[i])%*%diag(weights[mask]/(r_all[mask,i]*r_all[mask,j]))%*%((all[mask,j]-mu[j]))
          }
          if(i==j){
            if(missing){
              mask <- stats::complete.cases(all[, c(i, j)])
              Np=sum(mask)
            }
            corcov[i,j]=1/(Np-1)* sum(weights[mask]*((all[mask,i]-mu[i])^2 / r_all[mask,i]^2-f_all[mask,j]*(1-r_all[mask,i])/r_all[mask,i]))
          }
        }}

      corcov=corcov+t(corcov)-diag(diag(corcov))
      colnames(corcov)=colnames(all)
      rownames(corcov)=colnames(all)
      covXY=corcov[all.vars(formula[[3]]),all.vars(formula[[2]])]
      covX=corcov[all.vars(formula[[3]]),all.vars(formula[[3]])]

      b=solve(covX)%*%covXY
      ests[ii+1,]=c(b)
    }
    output0=t(matrix(colMeans(ests[-1,])))
    output0=rbind(output0,apply(ests[-1,1:npar,drop=FALSE],2,stats::sd))
    rownames(output0)=c("mean","sd")
    output0=rbind(output0,apply(ests[-1,1:npar,drop=FALSE],2,stats::quantile,prob=prob))
    if(length(prob)==1) rownames(output0)[3]=paste0(prob*100,"%")
    nms=paste(rep(all.vars(formula[[2]]),each=npred),"~",rep(all.vars(formula[[3]])))
    colnames(output0)=nms
    colnames(ests)=nms
  }

  if(method=="freq"){
    ests=matrix(,nboot+1,npar)
    EAPm=sapply(latent,function(x) x$theta[,1])
    EAPs=sapply(latent,function(x) x$theta[,2])

    ind_Y_obs=observed_var[which(observed_var%in%all.vars(formula[[2]]))]
    if(length(ind_Y_obs)!=0){
      Y_obs=observed[,ind_Y_obs,drop=FALSE]
      colnames(Y_obs)=ind_Y_obs
    } else Y_obs=NULL

    ind_X_obs=observed_var[which(observed_var%in%all.vars(formula[[3]]))]
    if(length(ind_X_obs)!=0){
      X_obs=observed[,ind_X_obs,drop=FALSE]
      colnames(X_obs)=ind_X_obs
    } else X_obs=NULL

    for(ii in 0:nboot){
      if(ii>0) select=sample(1:N,replace=TRUE) else select=1:N

      y=EAPm[select,,drop=FALSE]
      sds=EAPs[select,,drop=FALSE]
      r=t(apply(y,2,stats::var)/(apply(y,2,stats::var)+t(sds)^2))
      f=t(apply(y,2,stats::var)+t(sds)^2)

      eta=y
      colnames(eta)=names(latent)

      ind_X_lat=nms_lat[which(nms_lat%in%all.vars(formula[[3]]))]
      if(length(ind_X_lat)!=0){
        X_lat=eta[,ind_X_lat,drop=FALSE]
        r_X=r[,ind_X_lat,drop=FALSE]
        f_X=f[,ind_X_lat,drop=FALSE]
        colnames(X_lat)=ind_X_lat
        colnames(r_X)=ind_X_lat
      } else{
        X_lat=NULL
        r_X=NULL
        f_X=NULL
      }

      ind_Y_lat=nms_lat[which(nms_lat%in%all.vars(formula[[2]]))]
      if(length(ind_Y_lat)!=0){
        Y_lat=eta[,ind_Y_lat,drop=FALSE]
        r_Y=r[,ind_Y_lat,drop=FALSE]
        f_Y=f[,ind_Y_lat,drop=FALSE]
        colnames(Y_lat)=ind_Y_lat
        colnames(r_Y)=ind_Y_lat
      } else{
        Y_lat=NULL
        r_Y=NULL
        f_Y=NULL
      }

      all=cbind(Y_lat,Y_obs[select,,drop=FALSE],X_lat,X_obs[select,,drop=FALSE])
      r_all=cbind(r_Y,Y_obs*0+1,r_X,X_obs*0+1)
      f_all=cbind(f_Y,Y_obs*0,f_X,X_obs*0)
      r_all[is.na(r_all)]=1
      f_all[is.na(f_all)]=0

      mu=colMeans(all,na.rm=TRUE)
      corcov=matrix(0,ncol(all),ncol(all))
      mask=rep(TRUE,N)

      for(i in 1:ncol(all))
        for(j in 1:ncol(all)){{
          Np=N
          if(j<i){
            if(missing){
              mask <- stats::complete.cases(all[, c(i, j)])
              Np=sum(mask)
            }
            corcov[i,j]=1/(Np-1)*t(all[mask,i]-mu[i])%*%diag(1/(r_all[mask,i]*r_all[mask,j]))%*%((all[mask,j]-mu[j]))
          }
          if(i==j){
            if(missing){
              mask <- stats::complete.cases(all[, c(i, j)])
              Np=sum(mask)
            }
            corcov[i,j]=1/(Np-1)* sum((all[mask,i]-mu[i])^2 / r_all[mask,i]^2-f_all[mask,j]*(1-r_all[mask,i])/r_all[mask,i])
          }
        }}

      corcov=corcov+t(corcov)-diag(diag(corcov))
      colnames(corcov)=colnames(all)
      rownames(corcov)=colnames(all)
      covXY=corcov[all.vars(formula[[3]]),all.vars(formula[[2]])]
      covX=corcov[all.vars(formula[[3]]),all.vars(formula[[3]])]

      b=solve(covX)%*%covXY
      ests[ii+1,]=c(b)
    }
    se_ests=apply(ests[-1,,drop=FALSE],2,stats::sd)
    output0=rbind(ests[1,,drop=FALSE],se_ests)
    rownames(output0)=c("est","se")
    nms=paste(rep(all.vars(formula[[2]]),each=npred),"~",rep(all.vars(formula[[3]])))
    colnames(ests)=nms
    colnames(output0)=nms
  }

  results=list(output=output0,samples=ests[-1,])
  class(results)="latregBIRT"
  return(results)
}
