library(shiny)
library(kmeansPackage)
library(ggplot2)

ui <- fluidPage(
  titlePanel("K-Means Clustering App"),

  sidebarLayout(
    sidebarPanel(
      numericInput("clusters", "Number of Clusters:", 3, min = 1),
      selectInput("xcol", "X Variable:",
                  choices = names(iris)[1:4]),
      selectInput("ycol", "Y Variable:",
                  choices = names(iris)[1:4])
    ),

    mainPanel(
      plotOutput("clusterPlot")
    )
  )
)

server <- function(input, output) {

  output$clusterPlot <- renderPlot({

    data <- iris[,1:4]

    km <- run_kmeans(data, centers = input$clusters)

    plot_kmeans(
      data,
      km,
      which(names(data) == input$xcol),
      which(names(data) == input$ycol)
    )

  })
}

shinyApp(ui = ui, server = server)
