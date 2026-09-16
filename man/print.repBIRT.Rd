\name{print.repBIRT}
\alias{print.repBIRT}
\alias{summary.repBIRT}
\alias{plot.repBIRT}

\title{
  Print, summarize, and plot a repBIRT object}
\description{
  \code{print} gives a short overview of the replicated datasets in a \code{repBIRT}-object. \code{summary} gives the mean, standard deviation, and percentiles of the replications, per item. \code{plot} produces a posterior predictive density overlay plot (using \code{\link[bayesplot:PPC-distributions]{bayesplot::ppc_dens_overlay}}) for one or more items.
}
\usage{
\method{print}{repBIRT}(x, digits=3, ...)
\method{summary}{repBIRT}(object, items=NULL, probs=c(.025,.25,.50,.75,.975), ...)
\method{plot}{repBIRT}(x, items=1, ...)
}
\arguments{

  \item{x}{A \code{repBIRT}-object.}
  \item{object}{A \code{repBIRT}-object.}
  \item{digits}{Number of decimal places the values are rounded to. Currently has no visible effect, as \code{print.repBIRT} only displays integer counts, but is included for consistency with the other \code{print} methods in this package.}
  \item{items}{A numeric vector indicating which items to summarize or plot. Default is all items for \code{summary}, and item \code{1} for \code{plot}.}
  \item{probs}{A numeric vector of strictly increasing probabilities to compute percentiles of the replications.}
  \item{...}{For \code{plot.repBIRT}, other arguments passed to \code{\link[bayesplot:PPC-distributions]{bayesplot::ppc_dens_overlay}}. For \code{print.repBIRT}, passed to \code{\link{print}}.}
}
\value{
  \code{print} returns its argument invisibly. \code{summary} returns a matrix of class \code{summary.repBIRT} with the mean, sd, and percentiles of the replications for the requested items. \code{plot} produces a plot per requested item and returns the corresponding \code{ggplot} object(s) invisibly.
}
\author{ Dylan Molenaar \email{d.molenaar@uva.nl}}

\seealso{

\code{\link{repBIRT}} to simulate replicated datasets using (a subset of) the posterior parameter samples.

}
\examples{
 data(out_beta)
 z_rep=repBIRT(out_beta,nrep=10)

 z_rep            # print.repBIRT
 summary(z_rep)   # summary.repBIRT
 plot(z_rep,items=1) # plot.repBIRT
}
\keyword{models}
\keyword{multivariate}
