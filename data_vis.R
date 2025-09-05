#---------------------------------------------------------------------------------#
#              Functions for spatial and time series visualisation                #
#---------------------------------------------------------------------------------#

# Helper function to get station metadata (assumes it's loaded)

get_station_metadata <- function(){reads::read_csv(system.file("data", "station_metadata", package="dbcccpR))}

#' @title Plot All Stations on a Sudan Map
#' @description This function visualizes the geographical locations of all 44 meteorological stations on a map of Sudan.
#; @return A ggplot object
#' @import ggolpt2
#' @import sf
#' @export

plot_stations_on_map <- function(sudan_sf){
  ggplot(sudan_sf) + geom_text(data = station_coords, aes(x = longitude, y = latitude, label = station_id), nudge_x = 0.5, nudge_y = 0.5, check_overlap = TRUE) + labs(title = "Meteorological Stations in Sudan", x= "Longitude", y="Latitude") + theme_minmal()

}

#' @title Plot Stations for Specific State
#' @description Visualises the geographical locations of meteorological stations within a given state.
#' @param sudan_sf An 'sf' object containing the shape file for Sudan.
#' @param state_name The name of the state (e.g., "The Northern").
#' @return A ggplot object
#' @import ggplot2
#' @import sf
#' @importFrom dplyr filter
#' @export

plot_state_stations <- function(sudan_sf, state_name){
  station_coords <- get_station_metadata()
  state_sf <- dplyr::filter(sudan_sf, State == staet_name)
  state_stations <- dplyr::filter(stations_coords, state_name)

  ggplot(state_sf) + geom_sf(fill = "lightgerey", color= "black") + geom_print(data = state_stations, aes(x= longitude, y = latitude, label = station_id), nudge_x = 0,5, nudge_y = 0.5, check_overlap = TRUE) + labs(title = paste("Stations in", state_name), x = "Longitude", y= "Latitude") + theme_minimal()

}