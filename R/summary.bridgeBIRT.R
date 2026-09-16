#' @export
#' @method summary bridgeBIRT
summary.bridgeBIRT=function(object,...){

  output <- list(
    log_ml = object[[1]],
    l_star = object[[2]],
    r1 = object[[3]],
    n_iter = length(object$r1_hist)
  )

  class(output) <- "summary.bridgeBIRT"

  return(output)
}

