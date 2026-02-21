install.packages(c("devtools", "roxygen2", "testthat", "usethis"))

library(devtools)
library(usethis)

create_package("kmeansPackage")

use_package("ggplot2")
use_package("stats")
use_package("shiny")
use_testthat()
