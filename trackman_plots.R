source("global.R")
source("theme_trackman.R")

#plot ball speed per club
shots |>
  #filter(date == most_recent) |>
  ggplot(aes(x = club, y = ball_speed, fill = club)) +
  geom_boxplot(alpha = 0.7) +
  scale_fill_trackman() +
  labs(
    title = "Ball Speed",
    subtitle = most_recent,
    x = NULL,
    y = "Ball Speed (mph)"
  ) +
  theme_trackman() +
  theme(legend.position = "none")
  