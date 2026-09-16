\name{repBIRT}
\alias{repBIRT}
\alias{repBIRT.BoundIRT}

\title{
  Simulate replicated datasets using the posterior parameter samples from a BoundIRT-object}
\description{
  To facilitate posterior predictive model checking, this function can be used to simulate replicated datasets for each of the samples from the posterior parameter distribution in a \code{BoundIRT}-object.}

\usage{
repBIRT(x, ...)
\method{repBIRT}{BoundIRT}(x, nrep=1000, silent=FALSE, ...)

}
\arguments{

  \item{x}{A \code{BoundIRT}-object}
  \item{nrep}{Number of replicated datasets to produce. See \bold{Details}.}
  \item{silent}{If TRUE no details are displayed about the progress}
  \item{...}{Currently unused.}
}

\details{
  \code{repBIRT} is a wrapper around \code{rBIRT} extracting the posterior parameter samples, and simulating data for a subset of the samples. That is, for many posterior predictive purposes, not all posterior parameter samples are needed. Therefore, only the last \code{nrep} samples will be used. Setting \code{nrep} to be equal to the total number of posterior samples will use all of them.}


\value{
  An object of class \code{repBIRT}, which is a list containing:
  \item{z_rep}{An array of size \code{nrep} by \code{N} by \code{nit} containing the replicated datasets.}
  \item{z}{The \code{N} by \code{nit} matrix of observed item scores used to fit the model (missing values coded as \code{NA}).}
  \item{N}{The number of persons.}
  \item{nit}{The number of items.}
  \item{model}{The fitted model.}
  \item{inflated}{The type of zero-one inflation used.}

  \code{\link{print.repBIRT}}, \code{\link{summary.repBIRT}} and \code{\link{plot.repBIRT}} methods are available for \code{repBIRT} objects: \code{print.repBIRT} gives a short overview of the replications, \code{summary.repBIRT} gives the mean, sd and percentiles of the per-item replication averages, and \code{plot.repBIRT} produces a \code{bayesplot::ppc_dens_overlay} density overlay plot for the requested item(s).
}
\references{
Gabry J, Simpson D, Vehtari A, Betancourt M, Gelman A (2019). Visualization in
  Bayesian workflow. \emph{Journal of the Royal Statistical Society, A}, \bold{182}, 389-402. \doi{10.1111/rssa.12378}

}
\author{ Dylan Molenaar \email{d.molenaar@uva.nl}}

\seealso{

\code{\link{fitBIRT}} to estimate various bounded continuous IRT models to data.

\code{\link{plot.BoundIRT}} to plot the item and test information curves and predicted densities for the different models.

\code{\link{coef.BoundIRT}} to extract item parameter estimates from a \code{BoundIRT} object.

\code{\link{loglikBIRT}} to calculate the log-likelihood for each person and each posterior sample. Needed to calculate WAIC and LOOIC for a given model.

\code{\link{bridgeBIRT}} to use bridge sampling to calculate the marginal loglikelihood for a model in a \code{BoundIRT} object.

\code{\link{latregBIRT}} to conduct a latent regression of the person parameters on some observed predictor variables.

}

\examples{
 #load the Abasement data and fitting results for the Beta IRT model
 data(Abasement)
 data(out_beta)

 #generate 10 replicated datasets
 z_rep=repBIRT(out_beta,nrep=10)
 z_rep

 #mean, sd and percentiles of the replications, per item
 summary(z_rep)

 #these can be used for e.g., posterior predictive checks
 plot(z_rep,items=1)      #density overlay for item 1
 plot(z_rep,items=1:2)    #density overlay for items 1 and 2

}
\keyword{models}
\keyword{multivariate}
