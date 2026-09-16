\name{ACL}
\alias{ACL}
\alias{ACL_index}
\alias{Abasement}
\alias{out_beta}

\docType{data}
\title{
  Adjectives Check List data}
\description{
  This dataset contains the bounded continuous items responses of 244 subjects to 218 items from 22 subscales of the Adjectives Check List (ACL; Gough & Heilbrun, 1980) including the covariate \code{female} which is coded \code{0} and \code{1}}

\format{
The item scores are in object \code{ACL} and have originally been scored on a 60 millimeter line segment on which the subjects had to indicate to what degree each adjective applies to them. These scores have been recoded into a [0,1] interval. The Abasement scale does not contain 1 scores but it does contain 0 scores. The item content (adjectives) are in the column names of the data matrix. The responses from items with an * in the item content are contra-indicative items and have been reversely coded.

The object \code{ACL_index} contains an index matrix with each i-th row corresponding to the i-th column in the ACL data matrix. In the index matrix it is indicated for each item which of the 22 ACL factors it is supposed to measure. The factor numbering is as follows:

\enumerate{
\item Communality
\item Achievement
\item Dominance
\item Endurance
\item Order
\item Intraception
\item Nurturance
\item Affiliation
\item Exhibition
\item Autonomy
\item Aggression
\item Change
\item Succorance
\item Abasement
\item Deference
\item Personal Adjustment
\item Ideal Self
\item Critical Parent
\item Nurturant Parent
\item Adult
\item Free Child
\item Adapted Child
}

All subscales of the ACL have been analyzed using bounded continuous IRT models with zero-one inflation by Molenaar et al. (2022; see Table 10 for the model fit statistics of all ACL subscales and see Table 11 for the parameter estimates).

For ease of the examples in this package, the item responses of the Abasement subscale are added to a separate dataset accessible via \code{data(Abasement)}. In addition, a zero-inflated Beta IRT model has been pre-estimated on the Abasement scale. The \code{fitBIRT} output object containing the estimation results is accessible via \code{data(out_beta)}. Note that the results by Molenaar et al. (2022; Tables 10 and 11) are based on a model with both zero and one inflation. Therefore, the estimates in \code{out_beta} and the subsequent model fit statistics obtained using \code{bridgeBIRT} are slightly different.

\code{out_beta} has been obtained using this code:
\preformatted{
set.seed(1310)
data(Abasement)
out_beta = fitBIRT(Abasement, model="beta")
}
}
\references{
Gough, H. G., & Heilbrun, A. B. (1980). \emph{The adjective check list, manual 1980 Edition}.
Consulting Psychologists Press.

Molenaar, D., Cúri, M., & Bazán, J.L. (2022). Zero and One Inflated Item Response Theory Models for Bounded Continuous Data. \emph{Journal of Educational and Behavioral Statistics}, \bold{47}, 693-735. \doi{10.3102/10769986221108455}
}

\examples{

data(ACL)
# show the item responses for the items measuring the first ACL factor (Communality)
head(ACL[,ACL_index[,3]==1])

}
\keyword{datasets}
