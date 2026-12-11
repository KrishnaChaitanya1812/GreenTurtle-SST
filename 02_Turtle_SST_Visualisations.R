# Install once if needed
install.packages(c("ggplot2", "readr", "dplyr"))

library(ggplot2)
library(readr)
library(dplyr)

# Import exported GEE data
sst <- read.csv("outputs/GBR_Green_Turtle_Monthly_SST.csv")


# Inspect columns
print(names(sst))
print(sst)

# Month labels - Base R (no dplyr required)
sst$month <- as.integer(sst$month)

sst$month_name <- factor(
  month.abb[sst$month],
  levels = month.abb
)

sst <- sst[order(sst$month), ]

print(sst)

# Chart 1: Monthly mean SST
p1 <- ggplot(sst, aes(x = month, y = mean_sst)) +
  geom_line(color = "#00897B", linewidth = 1.3) +
  geom_point(color = "#00897B", size = 3.5) +
  scale_x_continuous(
    breaks = 1:12,
    labels = month.abb
  ) +
  labs(
    title = "Seasonal Sea Surface Temperature",
    subtitle = "At recorded green turtle occurrence locations | GBR, 2004–2025",
    x = NULL,
    y = "Mean SST (°C)"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(face = "bold", size = 18),
    panel.grid.minor = element_blank()
  )

print(p1)

ggsave("figures/Monthly_SST.png", p1,
       width = 10, height = 6, dpi = 300)







citation()
citation("robis")