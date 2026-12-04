# theme_trackman.R
# Usage:
#   source("theme_trackman.R")
#   ggplot(...) + geom_point() +
#     labs(title = "CARRY BY CLUB", subtitle = "DECEMBER 1 SESSION") +
#     theme_trackman()

library(ggplot2)

tm_colours <- c(
  navy       = "#141B2D",
  panel      = "#1B2438",
  grid       = "#2B3550",
  text       = "#E8EBF1",
  muted      = "#9AA3B5",
  orange     = "#F26B21",
  light_grey = "#EFEFF4",  # background
  charcoal   = "#414141",  # title
  white      = "#FFFFFF",  # gridlines
  black      = "#111111"   # text
)

club_cols <- c(
  "56"     = "#8C5A3C",  # brown
  "50"     = "#FF9F68",  # light orange
  "PW"     = "#9AA3B5",  # grey
  "9i"     = "#141B2D",  # navy
  "8i"     = "#E9578C",  # pink
  "7i"     = "#9B7EDE",  # purple
  "6i"     = "#4FA3E0",  # blue
  "5i"     = "#2EC4B6",  # teal
  "4i"     = "#7BC67E",  # green
  "3W"     = "#F5C542",  # yellow
  "Driver" = "#F26B21"   # orange
)

club_order <- names(club_cols)

theme_trackman <- function(base_size = 11) {
  theme_minimal(base_size = base_size) +
    theme(
      plot.background  = element_rect(fill = tm_colours[["light_grey"]], colour = NA),
      panel.background = element_rect(fill = tm_colours[["light_grey"]], colour = NA),
      panel.grid.major = element_line(colour = tm_colours[["white"]], linewidth = 0.6),
      panel.grid.minor = element_blank(),
      text             = element_text(colour = tm_colours[["black"]]),
      axis.text        = element_text(colour = tm_colours[["black"]]),
      plot.title       = element_text(colour = tm_colours[["charcoal"]], size = rel(1.6),
                                      margin = margin(b = 2)),
      plot.subtitle    = element_text(colour = tm_colours[["orange"]], face = "bold",
                                      size = rel(0.95), margin = margin(b = 12)),
      plot.title.position = "plot",
      strip.text       = element_text(colour = tm_colours[["orange"]], face = "bold"),
      legend.position  = "top"
    )
}

scale_colour_trackman <- function(...) {
  scale_colour_manual(
    values = club_cols,
    breaks = club_order,
    drop = FALSE,
    ...
  )
}

scale_fill_trackman <- function(...) {
  scale_fill_manual(
    values = club_cols,
    breaks = club_order,
    drop = FALSE,
    ...
  )
}
