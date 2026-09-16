\name{print.bridgeBIRT}
\alias{print.bridgeBIRT}
\alias{summary.bridgeBIRT}
\alias{plot.bridgeBIRT}

\title{
  Print, summarize, and plot a bridgeBIRT object}
\description{
  \code{print} gives the estimated (log-)marginal likelihood of a \code{bridgeBIRT}-object. \code{summary} gives an overview of the bridge sampling results. \code{plot} plots the estimated marginal log-likelihood against the iterations of the bridge sampling algorithm, to inspect convergence.
}
\usage{
\method{print}{bridgeBIRT}(x, digits=3, ...)
\method{summary}{bridgeBIRT}(object, ...)
\method{plot}{bridgeBIRT}(x, xlab="iteration", ylab="marginal log-likelihood", type="l", ...)
}
\arguments{

  \item{x}{A \code{bridgeBIRT}-object.}
  \item{object}{A \code{bridgeBIRT}-object.}
  \item{digits}{Number of decimal places the values are rounded to.}
  \item{xlab, ylab, type}{Standard plotting arguments, see \code{\link{plot.default}}.}
  \item{...}{Other arguments passed to \code{\link{print}} (for \code{print.bridgeBIRT}) or \code{\link{plot.default}} (for \code{plot.bridgeBIRT}).}
}
\value{
  \code{print} returns its argument invisibly. \code{summary} returns an object of class \code{summary.bridgeBIRT}, a list with elements \code{log_ml} (the estimated log-marginal likelihood), \code{l_star}, \code{r1}, and \code{n_iter} (the number of algorithm iterations used). \code{plot} is called for its side effect of producing a plot.
}
\author{ Dylan Molenaar \email{d.molenaar@uva.nl}}

\seealso{

\code{\link{bridgeBIRT}} to use bridge sampling to calculate the marginal loglikelihood for a model in a \code{BoundIRT} object.

}
\examples{
 \donttest{
   data(out_beta)
   res=bridgeBIRT(out_beta)

   res            # print.bridgeBIRT
   summary(res)   # summary.bridgeBIRT
   plot(res)      # plot.bridgeBIRT
 }
}
\keyword{models}
\keyword{multivariate}
