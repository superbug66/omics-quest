library(tidyverse)
library(poisonfrogs)
library(dplyr)
library(patchwork)

# Reading the data
peng_data <- penguins

  # Could also be done via the web 
  ## data <- data <- "https://raw.githubusercontent.com/allisonhorst/palmerpenguins/main/inst/extdata/penguins.csv"
  ## peng_data <- read.csv(data)


# Removing all the missing values from the dataset 
peng_data_new <- peng_data %>% 
  filter(!is.na(peng_data$sex))


#creating a file to store all the plots
plot_dir <- "Lvl-0/PengPlots"
  
  if(!dir.exists(plot_dir)){              ## checks if the files exists and creates a new one only if it doesn't
   dir.create(plot_dir, recursive = TRUE)
}

# Plot 1: Species vs Bill Length 
PengPlot1 <- ggplot(data = peng_data, aes(species, bill_len, fill = sex)) +
  geom_boxplot() +
  scale_fill_poison("Opbluejeans", type = "discrete", direction = 1) +
  labs(title = "Bill length across species (before data tidying)", x = "Species", y = "Bill length (mm)")

PengPlot1.1 <- ggplot(data = peng_data_new, aes(species, bill_len, fill = sex)) +
  geom_boxplot() +
  scale_fill_poison("Opbluejeans", type = "discrete", direction = 1) +
  labs(title = "Bill length across species (after data tidying)", x = "Species", y = "Bill length (mm)")

# Plot 2: Species vs Sex-dependant body mass across species
PengPlot2 <- ggplot(data = peng_data_new, aes(x = species, y = body_mass, fill = sex)) + 
  geom_boxplot() +
  scale_fill_poison("Eanthonyi", type = "discrete", direction = 1) +
  facet_grid(cols=vars(sex)) +
  labs(title = "Sex-dependant body mass across species", x = "Species", y = "Body mass in g")

# Plot 3: Flipper length vs Body mass
PengPlot3 <- ggplot(data = peng_data_new, aes(x = flipper_len, y = body_mass, colour = sex)) + 
  geom_point() +
  scale_colour_poison("Ptomopterna", type = "discrete", direction = 1) +
  facet_grid(cols=vars(species)) +
  labs(title = "Flippers vs Weight: Species overview", x = "Flipper Length (mm)", y = "Body mass in g")

# Plot 4: Bill length vs Bill depth across species with poison_palette()
PengPlot4 <- ggplot(data = peng_data_new, aes(x = bill_len, y = bill_dep, colour = sex, shape = sex)) + 
  geom_point(alpha = 0.5, stroke = 2) +
  facet_grid(col=vars(species)) +
  scale_colour_poison("Haureoguttatum", type = "discrete", direction = 1) +
  labs(title = "Comparing bill dimensions", x = "Bill Length (mm)", y = "Bill Depth (mm)")

<<<<<<< HEAD
# Plot 5: Bill length vs Bill depth across species with poison_palette()
PengPlot5 <- ggplot(data = peng_data_new, aes(x = body_mass, y = species, colour = sex)) + 
  geom_boxplot() +
  facet_grid(cols=vars(sex)) +
  scale_colour_poison("Atrivittata", type = "discrete", direction = 1) +
  labs(title = "BM Comparison", x = "Body Mass (in g)", y = "Species")

#collating the plots into a tibble lst 
plots <- tibble::lst(PengPlot1,PengPlot1.1,PengPlot2,PengPlot3,PengPlot4,PengPlot5)
=======
#collating the plots into a tibble lst 
plots <- tibble::lst(PengPlot1,PengPlot1.1,PengPlot2,PengPlot3,PengPlot4)
>>>>>>> level-00-R-survival-kit

#saving all the plots as individual .png files in the PengPlots folder
for(name in names(plots)){
  ggsave(paste0(name, ".png"),plots[[name]], path = plot_dir,
         width = 7, height = 5,dpi = 300)
}
list.files(plot_dir, full.names = TRUE)  #checks the names of the files in the plot_dir directory

#saving all the plots as a single pdf file
mergeplot <- wrap_plots(plots, ncol = 2)  #patchwork package
ggsave(file.path(plot_dir, "Palmer's Penguin Plots.pdf"), mergeplot, width = 15, height = 10)


print("Plots Saved!")