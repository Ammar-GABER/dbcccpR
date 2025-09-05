# This is the main package file for dbcccpR
# All functions are documented using roxygen2 syntax

#' @title A Toolbox for Analysing Climate Change Projections in Sudan
#' @description The 'dbcccpR' package provides a suite of tools for visualising,
#' analysing, and comparing the Downscaled and Bias-Corrected Climate Change Projections (DBCCCP) dataset for Sudan.
#' @name dbcccpR
#' @doctype package
#' @keywords package
#' @useDynLib dbcccpR, .registration = TRUE
NULL

# Example helper function to load a dataset file
# Assumes the dataset is structured as described in the report

load_dbcccp_data <- function(station_id, scenario, time_period){
   # Construct file path based on report's naming convention
   file_path <- file.path("path/to/your/dbcccp/dataset", $user must specify this path, paste0(
   "NAOP-Readiness_", station_id,"_Combined_", scenario, "_", time_period,"_v1.csv"))
   
  if(!file.exists(file_pth)){warning(paste("File not found:", file_path)), return(NULL)}
  # Read the CSV file
  Read::read_csv(file_path, col_types=readr::cols(date=readr::col_date()))


}
