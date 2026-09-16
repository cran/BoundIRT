\name{loo}
\alias{loo}
\alias{waic}
\alias{loo.BoundIRT}
\alias{waic.BoundIRT}

\title{
  Calculate WAIC and LOOIC for a BoundIRT object}
\description{
  These functions calculate the (marginal) WAIC and LOOIC for a fitted \code{BoundIRT} object.
}

\usage{
\method{loo}{BoundIRT}(x, marginal=TRUE, nquad=15, silent=FALSE, ...)

\method{waic}{BoundIRT}(x, marginal=TRUE, nquad=15, silent=FALSE, ...)
}
\arguments{

  \item{x}{A \code{BoundIRT}-object.}
  \item{marginal}{If \code{TRUE} (default) the marginal log-likelihood is used, otherwise the conditional log-likelihood is used. See \code{\link{loglikBIRT}}.}
  \item{nquad}{If \code{marginal=TRUE} this argument determines the number of quadrature points used to approximate the integral in the marginal likelihood. See \code{\link{loglikBIRT}}.}
  \item{silent}{If TRUE no details are displayed about the progress of \code{\link{loglikBIRT}}.}
  \item{...}{Other arguments passed to \code{\link[loo:loo]{loo}} or \code{\link[loo:waic]{waic}} from R-package 'loo'.}
}
\details{
  \code{loo} and \code{waic} first call \code{\link{loglikBIRT}} to obtain the (marginal) log-likelihood values for each person and each posterior sample, and then pass these on to functions \code{\link[loo:loo]{loo}} and \code{\link[loo:waic]{waic}} from R-package \code{loo} to calculate the LOOIC and WAIC, respectively.
}
\value{
  An object of class \code{loo} (for \code{loo}) or of class \code{waic} (for \code{waic}), as returned by R-package \code{loo}. See \code{\link[loo:loo]{loo}} and \code{\link[loo:waic]{waic}}.
}
\references{
Vehtari, A., Gelman, A., & Gabry, J. (2017). Practical Bayesian model evaluation using leave-one-out cross-validation and WAIC. \emph{Statistics and Computing}, \bold{27}, 1413-1432. \doi{10.1007/s11222-016-9696-4}
}



\author{ Dylan Molenaar \email{d.molenaar@uva.nl}}

\seealso{

\code{\link{loglikBIRT}} to calculate the (marginal or conditional) log-likelihood values directly.

\code{\link{fitBIRT}} to estimate various bounded continuous IRT models to data.

\code{\link{bridgeBIRT}} to use bridge sampling to calculate the fully marginalized loglikelihood for a model in a \code{BoundIRT} object.

}
\examples{
 #read in the prefitted results from the Abasement data (see ?Abasement and ?out_beta)
 data(out_beta)

 \donttest{
   if (requireNamespace("loo", quietly = TRUE)) {
     loo(out_beta)    # marginal LOOIC
     waic(out_beta)   # marginal WAIC
   }
 }

}
\keyword{models}
\keyword{multivariate}
