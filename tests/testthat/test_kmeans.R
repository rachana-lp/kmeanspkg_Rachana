test_that("run_kmeans returns kmeans object", {
  data(iris)
  result <- run_kmeans(iris[,1:4], centers = 3)

  expect_s3_class(result, "kmeans")
  expect_equal(length(unique(result$cluster)), 3)
})

test_that("run_kmeans errors on non-numeric data", {
  expect_error(run_kmeans(iris))
})

test_that("plot_kmeans returns ggplot", {
  data(iris)
  km <- run_kmeans(iris[,1:4], 3)
  p <- plot_kmeans(iris[,1:4], km)

  expect_s3_class(p, "ggplot")
})
