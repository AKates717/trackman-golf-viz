library(tidyverse)

#read the data in
shots <- read_csv("shots.csv") |>
  mutate(club = factor(club, levels = club_order))

#get most recent date
most_recent <- max(shots$date)












