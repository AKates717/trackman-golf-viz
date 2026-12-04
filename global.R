library(tidyverse)
library(janitor)
library(plotly)
library(shiny)

#my clubs
club_order <- c("LW", "SW", "GW", "PW", "9i", "8i", "7i", "6i", "5i", "4i","3W", "Driver")

#read the data in
shots <- read_csv("shots.csv") |>
  mutate(club = factor(club, levels = club_order))

#all dates
practice_dates <- shots |>
  distinct(date)

#get most recent date
most_recent <- max(shots$date)

#metrics
trackman_metrics <- shots |>
  colnames()










