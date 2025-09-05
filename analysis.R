#-------------------------------------------------------------------------------------------#
#                     Functions for descriptive and comparative analysis                    #
#-------------------------------------------------------------------------------------------#

#' @title Summarize Station Data
#' @description Provides descriptive statistics (mean, min, max, std dev) for a given climate variable.
#' @param station_id The station ID (e.g., "KSL").
#' @param scenario The scenario (e.g., "RCP_45").
#' @param time_period The Time period (e.g., "2021-2050").
#' @param variable The climate variable (e.g., "Precipitation_mm", "Tmin_C", or "Tmax_C").
#' @return A data frame with summary statistics.
#' @importFrom dplyr summerise
#' @importFrom magritte %>% 
#' @export

summarize_station <- function(station_id, scenario, time_period, variable){
  Data <- load_dbcccp_data(station_id, scenario, time_period)
  If (is.null(data)) return(NULL)

  data %>%
    Dplyr::summarise(Mean = mean(.data[[variable]], na.rm = TRUE), Median = median(.data[[variable]], na.rm = TRUE), SD = sd(.data[[variable]], na.rm = TRUE), Min = min(.data[[variable]], na.rm = TRUE), Max= max(.data[[variable]], na.rm = TRUE))
}


#' @title Compare Climate Variables Across Scenarios
#' @description Visualises the comparison of a climate variable between different scenarios.
#' @param station_id The station ID (e.g., "KSL").
#' @param variable The climate variable ("Precipitation_mm", "Tmin_C", or "Tmax_C").
#' @param scenarios A vector of scenario names to compare (e.g., "Historical", "RCP_85", or "RCP_45").
#' @param period A vector of time periods to compare (e.g., c("1971-2000","2021-2050","2051-2080")).
#' @return A ggplot object.
#' @import ggplot2
#' @import From dplyr bind_rows
#' @export

compare_scenarios <- function(station_id, variables, scenarios, period){
  combined_data <- data.frame()
  
   for (s in scenarios){
     for (p in periods){
       Data <- load_dbcccp_data(station_id, s, p)
       If (!is.null(data)){
       data$Scenario <- s
       data#Period <- p
       combined_data <- dplyr::bind_rows(combined_data, data)


     }
   
   }
}

If (nrow(combined_data) == 0){
   warning("No data found for the specified scenarios and periods.")
   return(NULL)


}
ggplot(combined_data, aes(x = Month, y = .data[[variable]], color = Scenario)) + geom_line(aes(livetype = Period)) + labs(title = "Comparison of", variable, "for Station", station_id), subtitle = paste("across", paste(scenarios, collapse = "&"), "and", paste(periods, collapse = "&")), x = "Month", y = variable) + theme_minimal()
}



