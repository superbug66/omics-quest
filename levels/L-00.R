library (tidyverse)
library(dplyr)

# Read the data 
peng_data <- penguins
View(peng_data)

# Removing all NA values from the dataset
peng_data <- peng_data %>%
  filter(!is.na(peng_data$sex))

ggplot(peng_data, aes(bill_len, bill_dep, fill = species)) +
  geom_boxplot() +
  facet_grid(cols=vars(sex)) +
  labs(title = "Bill dimension variation in sexes across species", x = "Bill length (mm)", y = "Bill Depth (mm)")

