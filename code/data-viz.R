

costindex <- read.csv(here("data", "cost-index.csv"))

# Create base day for lubridate
costindex <- cbind(costindex, day = "01")
costindex <- costindex  |>
  unite(date, year, month, day, sep = "-")
costindex$date <- ymd(costindex$date)
costindex$year <- year(costindex$date)

costindex <- costindex |>
  group_by(series) |>
  mutate(
    index_scaled = (data/nth(data, 1)) * 100,
  label = as.factor(
      recode(series,
        "mci" = "Municipal Cost Index",
        "cpiu" = "Consumer Price Index, Urban",
      )
    )
  ) |>
  ungroup()

# Reset covid recession date
covid.start = ymd("2020-02-01")
covid.end = ymd("2020-05-01")

# Annotations for recessions
annot_index = read.table(text =
    "date|chg|just|text
    2020-05-15|99|0|The Great Suppression",
  sep = "|", header = TRUE, stringsAsFactors = FALSE)
annot_index$text = gsub("<br>", "\n", annot_index$text)

costindex |>
  ggplot() +
  annotate("rect", xmin = covid.start, xmax = covid.end, ymin = -Inf, ymax = Inf, alpha = 0.75, fill = "#DDDDDD") +
  geom_line(
    aes(y = index_scaled, x = ymd(date), group = series, color = label),
    size = 1
  ) +
  # read in annotations
  geom_label(
    data = annot_index,
    aes(x = ymd(date), y = chg, label = text, hjust = just),
    family = "Public Sans",
    lineheight = 0.95,
    size = 4,
    label.size = 0,
    color = "#333333"
  ) +
  coord_cartesian(clip = "off") +
  scale_x_date(
    date_labels = "%Y-%m",
    date_breaks = "6 months",
    #limits = c(as.Date("2017-12-16"), NA),
    expand = c(0, 0)
  ) +
  scale_y_continuous(
    limits = c(95, 150),
    breaks = c(95, 100, 105, 110, 115, 120, 125, 130, 135, 140, 145, 150),
    expand = c(0, 0)
  ) +
  scale_colour_manual(
    values = c("#ff5e00", "#0072b2")
  ) +
  # Theming
  labs(
    title = "Municipal prices have consistently grown faster than consumer prices",
    subtitle = "Price indicies for the <span style='color:#0072b2'>municipal governments (municipal cost index)</span> and <span style='color:#ff5e00'>consumers (consumer price index, urban)</span>, 2016-01-01 = 100",
    caption = caption_text,
    y = NULL,
    x = NULL) +
  theme_cbgoodman() +
  theme(
    # no legend
    legend.position = "none",
    # adjust to change label on lines
    axis.text.x = element_text(
      size = 11,
      hjust = 0.95,
      vjust = 0.5,
      angle = 90
    )
  )

ggsave(
  "index-mci-cpi.png",
  path = "./img",
  bg = "#ffffff",
  width = 14,
  height = 10,
  units = "in",
  dpi = "retina",
  device = grDevices::png
)