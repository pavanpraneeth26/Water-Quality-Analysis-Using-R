# FILE 3: Interactive Shiny dashboard
# Keep app.R and water_quality_dataset.csv in the same folder.
# Run: shiny::runApp()

packages <- c("shiny", "ggplot2", "dplyr", "DT", "plotly")
for (pkg in packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) install.packages(pkg)
}
library(shiny)
library(ggplot2)
library(dplyr)
library(DT)
library(plotly)

data <- read.csv("water_quality_dataset.csv")

ui <- fluidPage(
  titlePanel("Water Quality Analysis and Prediction Dashboard"),
  sidebarLayout(
    sidebarPanel(
      sliderInput("ph_range", "Select pH range:",
                  min = 0, max = 14, value = c(6, 9)),
      sliderInput("wqi_range", "Select illustrative WQI range:",
                  min = 0, max = 100, value = c(0, 100)),
      helpText("This custom WQI is educational, not an official safety rating.")
    ),
    mainPanel(
      h3("Water Quality Summary"),
      fluidRow(
        column(6, h4("Average WQI"), textOutput("avg_wqi")),
        column(6, h4("Average pH"), textOutput("avg_ph"))
      ),
      fluidRow(
        column(6, h4("Average Temperature"), textOutput("avg_temp")),
        column(6, h4("Average Dissolved Oxygen"), textOutput("avg_do"))
      ),
      tabsetPanel(
        tabPanel("WQI Chart", plotlyOutput("wqi_plot")),
        tabPanel("pH Chart", plotlyOutput("ph_plot")),
        tabPanel("Temperature", plotlyOutput("temp_plot")),
        tabPanel("Turbidity", plotlyOutput("turbidity_plot")),
        tabPanel("Dataset", DTOutput("data_table"))
      )
    )
  )
)

server <- function(input, output, session) {
  filtered_data <- reactive({
    data %>%
      filter(pH >= input$ph_range[1],
             pH <= input$ph_range[2],
             WQI >= input$wqi_range[1],
             WQI <= input$wqi_range[2])
  })

  output$avg_wqi <- renderText({
    d <- filtered_data()
    if (nrow(d) == 0) return("No matching data")
    round(mean(d$WQI), 2)
  })

  output$avg_ph <- renderText({
    d <- filtered_data()
    if (nrow(d) == 0) return("No matching data")
    round(mean(d$pH), 2)
  })

  output$avg_temp <- renderText({
    d <- filtered_data()
    if (nrow(d) == 0) return("No matching data")
    paste(round(mean(d$Temperature), 2), "°C")
  })

  output$avg_do <- renderText({
    d <- filtered_data()
    if (nrow(d) == 0) return("No matching data")
    paste(round(mean(d$Dissolved_Oxygen), 2), "mg/L")
  })

  output$wqi_plot <- renderPlotly({
    d <- filtered_data()
    validate(need(nrow(d) > 0, "No records match these filters."))
    p <- ggplot(d, aes(Sample_ID, WQI)) +
      geom_line() + geom_point() +
      labs(title = "Illustrative WQI by Sample",
           x = "Sample ID", y = "WQI Score") +
      theme_minimal()
    ggplotly(p)
  })

  output$ph_plot <- renderPlotly({
    d <- filtered_data()
    validate(need(nrow(d) > 0, "No records match these filters."))
    p <- ggplot(d, aes(x = pH)) +
      geom_histogram(bins = 20, fill = "lightgreen",
                     color = "black") +
      labs(title = "pH Distribution", x = "pH",
           y = "Frequency") +
      theme_minimal()
    ggplotly(p)
  })

  output$temp_plot <- renderPlotly({
    d <- filtered_data()
    validate(need(nrow(d) > 0, "No records match these filters."))
    p <- ggplot(d, aes(Sample_ID, Temperature)) +
      geom_line() + geom_point() +
      labs(title = "Temperature by Sample",
           x = "Sample ID", y = "Temperature (°C)") +
      theme_minimal()
    ggplotly(p)
  })

  output$turbidity_plot <- renderPlotly({
    d <- filtered_data()
    validate(need(nrow(d) > 0, "No records match these filters."))
    p <- ggplot(d, aes(Sample_ID, Turbidity)) +
      geom_point() +
      labs(title = "Turbidity by Sample",
           x = "Sample ID", y = "Turbidity (NTU)") +
      theme_minimal()
    ggplotly(p)
  })

  output$data_table <- renderDT({
    datatable(filtered_data(), options = list(pageLength = 10),
              rownames = FALSE)
  })
}

shinyApp(ui = ui, server = server)
