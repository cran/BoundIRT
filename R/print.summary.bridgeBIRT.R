#' @export
#' @method print summary.bridgeBIRT
print.summary.bridgeBIRT <- function(x, digits=3, ...) {

  cat("Bridge sampling overview\n\n")

  cat("Log-marginal likelihood:\n")
  print(round(x$log_ml, digits), ...)

  cat("\nl* used:\n")
  print(round(x$l_star, digits), ...)

  cat("\nr1 estimate:\n")
  print(round(x$r1, digits), ...)
  cat("\nNumber of iterations:\n")
  print(x$n_iter)
}
