\name{print.latregBIRT}
\alias{print.latregBIRT}
\alias{summary.latregBIRT}
\alias{plot.latregBIRT}
\alias{coef.latregBIRT}

\title{
  Print, summarize, plot, and extract coefficients from a latregBIRT object}
\description{
  \code{print} gives the (bootstrap) regression slope estimates of a \code{latregBIRT}-object. \code{summary} gives the estimates plus percentiles for one or more regression slopes. \code{plot} gives histograms and QQ-plots of the (bootstrap) sampling distribution for one or more regression slopes. \code{coef} extracts the point estimates of the regression slopes.
}
\usage{
\method{print}{latregBIRT}(x, digits=3, ...)
\method{summary}{latregBIRT}(object, pars=NULL, prob=c(.025,.25,.50,.75,.975), ...)
\method{plot}{latregBIRT}(x, pars=NULL, ask=TRUE, ...)
\method{coef}{latregBIRT}(object, ...)
}
\arguments{

  \item{x}{A \code{latregBIRT}-object.}
  \item{object}{A \code{latregBIRT}-object.}
  \item{digits}{Number of decimal places the values are rounded to.}
  \item{pars}{A formula, or list of formulas, indicating which regression slope(s) to summarize or plot (see \bold{Examples} in \code{\link{latregBIRT}}). If \code{NULL} (default), all regression slopes are used.}
  \item{prob}{A numeric vector of strictly increasing probabilities to compute percentiles of the regression slope(s).}
  \item{ask}{If \code{TRUE} (default), the user is prompted before each new plotting page.}
  \item{...}{Other arguments. For \code{print.latregBIRT}, passed to \code{\link{print}}.}
}
\value{
  \code{print} returns its argument invisibly. \code{summary} returns a matrix of class \code{summary.latregBIRT} with the (bootstrap) mean/estimate, standard deviation/error, and percentiles for the requested regression slope(s). \code{plot} is called for its side effect of producing plots. \code{coef} returns a matrix with the point estimates of the regression slopes.
}
\author{ Dylan Molenaar \email{d.molenaar@uva.nl}}

\seealso{

\code{\link{latregBIRT}} to conduct a latent regression of the person parameters on some observed predictor variables.

}
\examples{
 data(out_beta)
 EAP=out_beta$theta[,1]
 N=length(EAP)
 age=.4*EAP+sqrt(1-.4^2)*rnorm(N)
 ses=.3*EAP+sqrt(1-.3^2)*rnorm(N)
 predictors=cbind(age,ses)
 res=latregBIRT(Abasement~age+ses,predictors,list(Abasement=out_beta))

 res              # print.latregBIRT
 summary(res)     # summary.latregBIRT
 coef(res)        # coef.latregBIRT
 \donttest{
   plot(res)      # plot.latregBIRT
 }
}
\keyword{models}
\keyword{multivariate}
