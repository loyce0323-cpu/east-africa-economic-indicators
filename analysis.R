library(tidyverse)

data <- read_csv("economic_indicators_long.csv")

glimpse(data)
summary_stats <- data %>%
  group_by(country, indicator) %>%
  summarise(
    mean_value = round(mean(value), 2),
    min_value = round(min(value), 2),
    max_value = round(max(value), 2),
    sd_value = round(sd(value), 2),
    .groups = "drop"
  )

print(summary_stats)
gdp_data <- data %>% filter(indicator == "GDP_Growth")

ggplot(gdp_data, aes(x = year, y = value, color = country)) +
  geom_line(linewidth = 1) +
  labs(
    title = "GDP Growth Trends by Country (2000–2023)",
    x = "Year",
    y = "GDP Growth (%)",
    color = "Country"
  ) +
  theme_minimal()
ggsave("gdp_growth_trends.png", width = 10, height = 6, dpi = 300)
inflation_data <- data %>% filter(indicator == "Inflation")

ggplot(inflation_data, aes(x = year, y = value, color = country)) +
  geom_line(linewidth = 1) +
  labs(
    title = "Inflation Trends by Country (2000–2023)",
    x = "Year",
    y = "Inflation (%)",
    color = "Country"
  ) +
  theme_minimal()

ggsave("inflation_trends.png", width = 10, height = 6, dpi = 300)

unemployment_data <- data %>% filter(indicator == "Unemployment")

ggplot(unemployment_data, aes(x = year, y = value, color = country)) +
  geom_line(linewidth = 1) +
  labs(
    title = "Unemployment Trends by Country (2000–2023)",
    x = "Year",
    y = "Unemployment (%)",
    color = "Country"
  ) +
  theme_minimal()
ggsave("unemployment_trends.png", width = 10, height = 6, dpi = 300)

# Reshape data so GDP and Inflation are side by side
wide_data <- data %>%
  filter(indicator %in% c("GDP_Growth", "Inflation")) %>%
  pivot_wider(names_from = indicator, values_from = value)

# Correlation test
cor.test(wide_data$GDP_Growth, wide_data$Inflation)


"Across these 5 East African countries from 2000–2023, 
there is no statistically significant relationship 
between inflation and GDP growth (r = 0.07, p = 0.45). 
This suggests that, at the regional level, 
GDP growth in these economies has been driven more 
by factors like infrastructure investment, agriculture output, 
and trade rather than directly by inflation rates."

 

ggplot(wide_data, aes(x = Inflation, y = GDP_Growth)) +
  geom_point(aes(color = country), size = 2) +
  geom_smooth(method = "lm", se = TRUE, color = "black") +
  labs(
    title = "GDP Growth vs Inflation (2000–2023)",
    x = "Inflation (%)",
    y = "GDP Growth (%)"
  ) +
  theme_minimal()

ggsave("gdp_vs_inflation_scatter.png", width = 10, height = 6, dpi = 300)