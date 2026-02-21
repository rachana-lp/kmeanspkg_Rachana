#' Run K-Means Clustering
#'
#' Performs K-means clustering on a numeric dataset.
#'
#' @param data A numeric matrix or data frame.
#' @param centers Number of clusters.
#' @param nstart Number of random sets.
#'
#' @return A kmeans object.
#' @export
#'
#' @examples
#' data(iris)
#' result <- run_kmeans(iris[,1:4], centers = 3)
run_kmeans <- function(data, centers = 3, nstart = 10) {
  if (!is.numeric(as.matrix(data))) {
    stop("Data must be numeric.")
  }
  
  stats::kmeans(data, centers = centers, nstart = nstart)
}