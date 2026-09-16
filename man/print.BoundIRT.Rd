\name{print.BoundIRT}
\alias{print.BoundIRT}
\alias{summary.BoundIRT}
\alias{mcmc}
\alias{mcmc.BoundIRT}

\title{
  Print, summarize, and extract sampling results from a BoundIRT object}
\description{
  \code{print} gives the posterior means and standard deviations of the item parameters of a \code{BoundIRT}-object. \code{summary} gives the default \code{rstan} summary overview of all sampled parameters. \code{mcmc} extracts the underlying \code{stanfit} object.
}
\usage{
\method{print}{BoundIRT}(x, digits=3, ...)
\method{summary}{BoundIRT}(object, ...)
\method{mcmc}{BoundIRT}(x, ...)
}
\arguments{

  \item{x}{A \code{BoundIRT}-object.}
  \item{object}{A \code{BoundIRT}-object.}
  \item{digits}{Number of decimal places the values are rounded to.}
  \item{...}{Other arguments. For \code{summary.BoundIRT} these are passed to \code{\link[rstan:stanfit-class]{rstan::summary}}; for \code{print.BoundIRT} they are passed to \code{\link{print}}.}
}
\value{
  \code{print} returns its argument invisibly. \code{summary} returns an object of class \code{summary.BoundIRT}, the result of \code{\link[rstan:stanfit-class]{rstan::summary}} applied to the \code{stanfit} object. \code{mcmc} returns that \code{stanfit} object directly.
}
\author{ Dylan Molenaar \email{d.molenaar@uva.nl}}

\seealso{

\code{\link{fitBIRT}} to estimate various bounded continuous IRT models to data.

\code{\link{coef.BoundIRT}} to extract item parameter estimates from a \code{BoundIRT} object.

\code{\link{plot.BoundIRT}} to plot the item and test information curves and predicted densities for the different models.

}
\examples{
 data(out_beta)

 out_beta          # print.BoundIRT
 summary(out_beta) # summary.BoundIRT
 mcmc(out_beta)    # the underlying stanfit object
}
\keyword{models}
\keyword{multivariate}
