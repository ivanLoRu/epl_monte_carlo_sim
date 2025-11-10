#############################################
# dependencies for the monte carlo football
# simulation project.
#############################################

required_packages <- c(
  # data source
  "worldfootballR",
  
  # data manipulation
  "dplyr",
  "tidyr",
  "purrr",
  "janitor",
  "lubridate",
  
  #plotting
  "MASS",
  "ggplot2",
  
  # db
  "DBI",
  "RPostgres",   # PostgreSQL support
  
  # project util
  "here",
  "glue"
)

install_if_missing <- function(pkg) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    message(paste("Installing package:", pkg))
    install.packages(pkg)
  }
}

# install
invisible(lapply(required_packages, install_if_missing))

# load
invisible(lapply(required_packages, library, character.only = TRUE))
