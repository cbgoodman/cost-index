library(here)
library(tidyverse)
library(showtext)
library(ggtext)

here("control.r")

# Fonts ------------------------------------------------------------------------
font_add("fa7-brands", "Font Awesome 7 Brands-Regular-400.otf")
font_add(
  "Public Sans",
  "PublicSans-Regular.ttf",
  italic = "PublicSans-Italic.ttf",
  bold = "PublicSans-SemiBold.ttf"
)

showtext_auto(enable = TRUE)
showtext_opts(dpi = 300)

# Setting up caption -----------------------------------------------------------
tt <- str_glue(
  "**Data**: U.S. Bureau of Labor Statistics & Smart Cities Dive<br>"
)

li <- str_glue("<span style='font-family:fa7-brands'>&#xf08c;</span>")
gh <- str_glue("<span style='font-family:fa7-brands'>&#xf09b;</span>")
bs <- str_glue("<span style='font-family:fa7-brands'>&#xe671;</span>")

caption_text <- str_glue(
  "{tt} {li} cbgoodman &nbsp; &nbsp; {gh} cbgoodman &nbsp; &nbsp; {bs} cbgoodman.co"
)

# Theme -----------------------------------------------------------------------
theme_cbgoodman = function(base_size = 15) {
  theme_minimal(base_size = base_size, base_family = "Public Sans") %+replace%
  theme(
    #legend.position = "none",
    panel.background = element_blank(),
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    panel.grid.major.y = element_line(
      colour = "light grey",
      linetype = "dashed",
      linewidth = .35
    ),
    #axis.ticks.x = element_line(color = "light grey"),
    axis.ticks.x = element_blank(),
    axis.text.y = element_text(hjust = 0.5),
    axis.ticks.y = element_blank(),
    axis.line.x = element_line(
      colour = "light grey",
      linetype = "solid",
      linewidth = .5
    ),
    # Adjust titles and captions
    plot.title.position = "plot",
    plot.caption.position = "plot",
    # breathing room for the plot + expand right for labels
    plot.margin = unit(c(1, 1, 1, 1), "cm"),
    # make the plot title bold and modify the bottom margin a bit
    plot.title = element_textbox_simple(
      family = "Public Sans",
      face = "bold",
      size = rel(1.6),
      margin = margin(b = 11),
      color = "#333333"
    ),
    # make the subtitle italic
    plot.subtitle = element_textbox_simple(
      family = "Public Sans",
      face = "italic",
      size = rel(1),
      margin = margin(b = 26),
      color = "#333333"
    ),
    plot.caption = element_markdown(
      size = rel(0.8),
      hjust = 0,
      lineheight = 1.2,
      margin = margin(t = 15),
      color = "#333333"
    )
  ) # Done defining theme
}

# Run code ---------------------------------------------------------------------
source(here("code", "data-viz.r"))