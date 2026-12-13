
library(shiny)
library(ggplot2)
library(caret)


components = read.csv('pc_cpu_gpu_polished-v2.csv', stringsAsFactors = T)


components$component_code = NULL
components$price_tier_code = NULL
components$name = NULL
components$cpu_brand_code = as.factor(components$cpu_brand_code)
components$gpu_vendor_code = as.factor(components$gpu_vendor_code)


model = readRDS("fm.rds")

ui = fluidPage(
  titlePanel("CPU & GPU Price"),
  sidebarLayout(
    sidebarPanel(
    
      tags$h3("Explore the data"),
      selectInput("var", "Variable", choices = names(components)),
      tags$h3("Predict a price"),
      selectInput("cpu_brand_code", "CPU brand (0 = GPU, 1 = AMD, 2 = Intel)",
                  choices = levels(components$cpu_brand_code)),
      selectInput("gpu_vendor_code", "GPU vendor (0 = CPU, 1 = NVIDIA, 2 = AMD)",
                  choices = levels(components$gpu_vendor_code)),
      numericInput("cores", "Cores", value = 8, min = min(components$cores), max = max(components$cores)),
      numericInput("GHz", "GHz", value = 3.5, min = min(components$GHz), max = max(components$GHz)),
      numericInput("watts", "Watts", value = 65, min = min(components$watts), max = max(components$watts)),
      numericInput("vram_gb", "VRAM (GB)", value = 0, min = min(components$vram_gb), max = max(components$vram_gb))
    ),
    mainPanel(
  
      plotOutput("hist"),
      textOutput("text"),
      tags$br(),
      tags$h3("Predicted price"),
      textOutput("pred")
    )
  )
)

server = function(input, output) {
  
  output$hist = renderPlot({
    if(is.numeric(components[, input$var])){
    
      ggplot(data = components, aes(x = components[, input$var])) +
        geom_histogram(bins = 30, color = "darkred", fill = "red") +
        labs(title = paste("Histogram of", input$var), x = input$var)
    } else {
     
      ggplot(data = components, aes(x = components[, input$var], fill = components[, input$var])) +
        geom_bar(color = 'black') +
        labs(title = paste("Bar chart of", input$var), x = input$var, fill = input$var)
    }
  })
  
 
  output$text = renderText({
    x = components[, input$var]
    if(is.numeric(x)){
     
      paste("Mean:", round(mean(x),2), " Median:", round(median(x),2),
            " SD:", round(sd(x),2), " Min:", min(x), " Max:", max(x),
            " IQR:", round(IQR(x),2))
    } else {
     
      t1 = table(x)
      paste(names(t1), "=", t1, collapse = "   ")
    }
  })
  
  
  output$pred = renderText({
    newdata = data.frame(cpu_brand_code = input$cpu_brand_code,
                         gpu_vendor_code = input$gpu_vendor_code,
                         cores = input$cores,
                         GHz = input$GHz,
                         watts = input$watts,
                         vram_gb = input$vram_gb)
    pred = predict(model, newdata)
    paste("£", round(pred, 2))
  })
}


shinyApp(ui = ui, server = server)
