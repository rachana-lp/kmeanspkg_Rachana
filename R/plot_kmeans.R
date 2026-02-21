#' Plot K-Means Clusters
#'
#' Plots the result of a K-means clustering.
#'
#' @param data Original dataset.
#' @param kmeans_result Output from run_kmeans().
#' @param x_col Column index for x-axis.
#' @param y_col Column index for y-axis.
#'
#' @return A ggplot object.
#' @export
#'
#' @examples
#' data(iris)
#' km <- run_kmeans(iris[,1:4], 3)
#' plot_kmeans(iris[,1:4], km, 1, 2)
plot_kmeans <- function(data, kmeans_result, x_col = 1, y_col = 2) {
  
  df <- as.data.frame(data)
  df$cluster <- as.factor(kmeans_result$cluster)
  
  ggplot2::ggplot(df, ggplot2::aes_string(
    x = names(df)[x_col],
    y = names(df)[y_col],
    color = "cluster"
  )) +
    ggplot2::geom_point(size = 3) +
    ggplot2::theme_minimal() +
    ggplot2::labs(color = "Cluster")
}