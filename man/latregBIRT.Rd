\name{latregBIRT}
\alias{latregBIRT}

\title{
  Multivariate latent regression with one or more BoundIRT latent variables and observed covariates}
\description{
  This function conducts a factor score regression using latent and observed variables (if any). The latent variables need to be esimated with \code{BoundIRT} but they can differ in their measurement model, as long as they are estimated on subscales administered to the same sample of subjects.
}

\usage{
latregBIRT(formula,
           observed,
           latent,
           method=c("bayes", "freq"),
           nboot=1000,
           prob=c(.025,.25,.50,.75,.975))}
\arguments{

  \item{formula}{A formula to specify the linear regression of the latent variable on the predictor variables in \code{X}. See \bold{Examples}.}

    \item{observed}{A matrix of predictor variables. The column names of the matrix should at least include the predictor names provided in \code{formula}. All other variables are ignored.}

    \item{latent}{A list of \code{BoundIRT} objects of which the element names correspond to the latent variables in \code{formula}. The objects need to be estimated on the same sample of subjects using the same number of MCMC samples.}
    \item{method}{A character string indicating the method to use for parameter estimation. Default uses a Bayesian bootstrap to approximate the posterior regression parameter distribution. Alternative is a frequentist approach which also gives the analytical estimates (which are idential to the Bayesian ones due to the uniform priors used) and a frequentist bootstrap to produce standard errors.}
    \item{nboot}{The number of bootstrap samples to obtain the standard errors. See \bold{Details}.}
    \item{prob}{A numeric vector of strictly increasing probabilities to compute posterior quantiles of the regression slopes.}

  }

\details{
  \code{latregBIRT} fits a multivariate regression model to the posterior latent variable means from one or more bounded continuous IRT models:

  \eqn{\bold{y}=\bold{Bx}+\epsilon}

  where \eqn{\bold{y}} and \eqn{\bold{x}} are vectors of respectively outcome and predictor variables, \eqn{\bold{B}} is a matrix of regression parameters, and \eqn{\epsilon} is a vector of residuals. Both \eqn{\bold{y}} and \eqn{\bold{x}} may contain one or more latent variables estimated on subsets of the item level data using function \code{fitBIRT}. The resulting \code{BoundIRT}-objects need to be collected in a list and provided to \code{latregBIRT} using argument \code{latent}. Using the posterior latent variable means and standard deviations, the regression model above is fit correcting for the posterior uncertainty in the latent variables. That is, as the latent variable posteriors are misspecified with respect to the predictor variables, they are only unbiased if the number of items approaches infinity. As applications of (bounded continuous) IRT models involve a finite number of items, the posterior covariance matrix of the latent variables and the predictor variables is adjusted for the nonzero variance in the latent variable posteriors. The correction is based on the two-step approach by Croon (2002) in which the factor scores from a linear factor model are estimated in step 1 and used in a regression model in step 2. As such, Croon's method is a statistically valid alternative to fitting the factor model and latent regression model simultaneously. Vermunt (2025) discusses how Croon's method can be generalized to models with heterogenous measurement error like IRT models. \code{latregBIRT} implements this idea by correcting the covariance matrix of the latent and observed variables using the formula from Vermunt (2025) and estimating the posterior distribution using Bayesian bootstrapping (or the sampling distribution in the case of \code{method="freq"}.
}
\value{
  \item{output}{A matrix containing the posterior regression slope means, standard deviations, and percentiles as specified in \code{prob}. For \code{method=freq}, point estimates and standard errors are provided.}
  \item{samples}{A matrix containing the bootstrap samples.}
}
\references{

Croon, M. (2002). Using predicted latent scores in general latent structure models. In G. Marcoulides and I. Moustaki (Eds.), \emph{Latent Variable and Latent Structure Models} (pp. 195-224). Lawrence Erlbaum.

Vermunt J.K. (2025). Stepwise estimation of latent variable models: An overview of approaches. \emph{Statistical Modelling}, \bold{25}(6),530-551. \doi{10.1177/1471082X251355693}

}
\author{ Dylan Molenaar \email{d.molenaar@uva.nl}}

\seealso{

\code{\link{fitBIRT}} to estimate various bounded continuous IRT models to data.

\code{\link{plot.BoundIRT}} to plot the item and test information curves and predicted densities for the different models.

\code{\link{coef.BoundIRT}} to extract item parameter estimates from a \code{BoundIRT} object.

\code{\link{loglikBIRT}} to calculate the log-likelihood for each person and each posterior sample. Needed to calculate WAIC and LOOIC for a given model.

\code{\link{bridgeBIRT}} to use bridge sampling to calculate the marginal loglikelihood for a model in a \code{BoundIRT} object.

\code{\link{rBIRT}} simulate data according to a (zero/one inflated) bounded IRT model.
}
\examples{

 ######################################
 # EXAMPLE 1: Multiple regression     #
 ######################################

 # open pre-estimated Beta IRT model on Abasement data (see ?Abasement)
  data(out_beta)

 # simulate a latent regression with 2 covariates

 EAP=out_beta$theta[,1]
 N=length(EAP)
 age=.4*EAP+sqrt(1-.4^2)*rnorm(N)
 ses=.3*EAP+sqrt(1-.3^2)*rnorm(N)

 # conduct latent regression
 predictors=cbind(age,ses)
 latregBIRT(Abasement~age+ses,predictors,list(Abasement=out_beta))


 ######################################
 # EXAMPLE 2: Multivariate regression #
 ######################################
 \donttest{
   # the following shows a more sophisticated latent regression model
   data(ACL)                               # see ?ACL for details about the data
   female = ACL[,1]
   Comm_items = ACL[,ACL_index[,3]==1]     # ACL factor: Communality
   Achiev_items = ACL[,ACL_index[,3]==2]   # ACL factor: Achievement
   Dom_items = ACL[,ACL_index[,3]==3]      # ACL factor: Dominance

   # fit measurement models to each of the subscales
   # (note, you can use different models for the different latent variables)
   # please also note that for illustrative purposes, only 20 mcmc samples are drawn.
   # in practice use (many) more

   set.seed(1234)
   Comm_res = fitBIRT(Comm_items, "beta",iter=20)
   Achiev_res = fitBIRT(Achiev_items, "samejima",iter=20)
   Dom_res = fitBIRT(Dom_items, "simplex",iter=20)

   observed=cbind(female)
   latent=list(Communality = Comm_res,
                Achievement = Achiev_res,
                Dominance = Dom_res)

   #conduct latent regression
   latreg_res = latregBIRT(Communality + Achievement ~ Dominance + female,
                           observed, latent)
   print(latreg_res)
   # cbind(Communality,Achievement) will also work
  }
}
\keyword{models}
\keyword{multivariate}
