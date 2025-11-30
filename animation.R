library(tidyverse)
library(gapminder)
library(gganimate)

####################################################################################
p1 <- ggplot(gapminder, aes(x = gdpPercap, lifeExp, size = pop, colour = continent)) +
  geom_point(alpha = 0.7, show.legend = FALSE)
p1

scales::show_col(gapminder::continent_colors)

p2 <- p1 +
  scale_color_manual(values = gapminder::continent_colors) +
  scale_x_log10(
    breaks = c(500, 1000, 2000, 4000, 8000, 16000, 32000, 64000, 128000),
    labels = c("500", "1000", "2000", "4000", "8k", "16k", "32k", "64k", "128k")
  ) +
  scale_y_continuous(breaks = seq(10, 90, by = 10))

# create a gganimate object
p2 + geom_text(aes(label = country), vjust = 1.5, size = 3) + ...

# Your time
## animate the plot with transition_time() to show changes over years


## save the animation as a gif file

###############################################################################
library(plotly)

gg <- ggplot(gapminder, aes(gdpPercap, lifeExp, color = continent)) +
  geom_point(aes(size = pop, frame = year, ids = country)) +
  scale_x_log10()

# use `ggplotly()` to animate the plot

## Your time
# save the plotly animation as an html file

################################################################################
# highlight with plotly()
penguins |>
  GGally::ggpairs(aes(color = species), columns = 3:6) %>%
  ggplotly() %>%
  highlight("plotly_selected")


## Your time: highlight with other gestures
