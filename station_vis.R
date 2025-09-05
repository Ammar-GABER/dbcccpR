#----------------------------------------------------------------------------------------------#
# 1. Visualising Meteorological Stations
# The plot_stations_on_map() function allows you to visualise all 44 meteorological stations
# on a map of Sudan
#----------------------------------------------------------------------------------------------#
library(dbcccpR)

# Load the Sudan shape file (replace with your file path0
Sudan.sf <- sf::st_read("path/to/sudan_states.shp")

# Plot all stations in the Sudan map
Plot_stations_on_map(sudan_sf)

# Plot stations for a specific state (e.g., "North Korodfan")
plot_state_stations(sudan_sf, "North Cordovan")

# 2. Time Series Plotting

# This function plots the monthly time series of specific station and scenario.

# Example: plot monthly precipitation for "KSL" station under RCP 8.5 for 2052-2080

plot_monthly_ts(station_id = "KSL", scenario = "RCP_85", time_period= "2051-2080", variable="precipitation_mm")

# 3. Descriptive statistics

# The summarize_station() function provides a quick statistical overview of the data

# Example: Summarise Tmax for "KRM" station under RCO 4.5 for the period 2021-205.

summary_stats <- summarize_station) station_id = "KRM", scenario = "RCP_54", time_period="2021-2050", variable="Max_C")
print(summary_stats)

# 4. Scenario Comparison

# The compare_scenarios() function helps visualise differences between climate scenarios.

# Compare average monthly precipitation between historical and future scenarios for stations:
compare_scenarios(station_id= "GDF", variable="precipitation_mm", scenarios = c("Historical","RCP_4.5","RCP_85"), time_period = c("1971-2000","2021-2050","2051-2080"))