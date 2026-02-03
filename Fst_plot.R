# Ensure you have moved the vcftools fst output from HPC to working directory
install.packages("patchwork")
install.packages("ggpubr")
install.packages("jpeg")
# Load libraries
library(ggplot2)
library(dplyr)
library(tidyverse)
library(patchwork)
library(ggpubr)
library(jpeg)

# Import the data (assuming tab-delimited file with header)
fst_complete_data <- read.table("C:/Users/oscar/Downloads/out.windowed.weir.fst", header = TRUE)

# Filter for chromosome chrI
# Just plot chrI
chrI_data <- data.frame(fst %>% filter(fst$CHROM == "chrI"))


# Basic plot: position vs mean Fst
fst_plot <- ggplot(fst_complete_data, aes(x = BIN_START, y = MEAN_FST)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  labs(title = "Fst across all chromosomes", x = "Position", y = "Mean Fst") +
  theme_minimal()+
  facet_wrap(~CHROM)+
  theme(plot.title = element_text(hjust = 0.5))
print(fst_plot)

fst_complete_data[fst_complete_data=="chr8"] <- "chr08"


fst_complete_data[order(fst_complete_data$MEAN_FST,decreasing=TRUE),]

eigenvec <- read.table("C:/Users/oscar/Downloads/stick.eigenvec")
plot(eigenvec$V3,eigenvec$V4)

set <- "100"

eigenValues100 <- read_delim("C:/Users/oscar/Downloads/plink_100/stick.eigenval", delim = " ", col_names = F)
eigenVectors100 <- read_delim("C:/Users/oscar/Downloads/plink_100/stick.eigenvec", delim = " ", col_names = F)

eigen_percent100 <- round((eigenValues100 / (sum(eigenValues100))*100), 2)

PCA0 <- ggplot(data = eigenVectors0) +
  geom_point(mapping = aes(x = X3, y = X4, colour = Population), size = 3, show.legend = TRUE ) +
  geom_hline(yintercept = 0, linetype="dotted") +
  geom_vline(xintercept = 0, linetype="dotted") +
  labs(title = "PCA of the 4 populations of stickleback based upon biallelic sites,\nno exclusion based on missing bases", x = "PCA1", y = "PCA2")+
  theme(plot.title = element_text(hjust = 0.5))

PCA30 <- ggplot(data = eigenVectors30) +
  geom_point(mapping = aes(x = X3, y = X4, colour = Population), size = 3, show.legend = TRUE ) +
  geom_hline(yintercept = 0, linetype="dotted") +
  geom_vline(xintercept = 0, linetype="dotted") +
  labs(title = "PCA of the 4 populations of stickleback based upon biallelic sites,\n>30% base resolution", x = "PCA1", y = "PCA2")+
  theme(plot.title = element_text(hjust = 0.5))

PCA70 <- ggplot(data = eigenVectors70) +
  geom_point(mapping = aes(x = X3, y = X4, colour = Population), size = 3, show.legend = TRUE ) +
  geom_hline(yintercept = 0, linetype="dotted") +
  geom_vline(xintercept = 0, linetype="dotted") +
  labs(title = "PCA of the 4 populations of stickleback based upon biallelic sites,\n>70% base resolution", x = "PCA1", y = "PCA2")+
  theme(plot.title = element_text(hjust = 0.5))

PCA100 <- ggplot(data = eigenVectors100) +
  geom_point(mapping = aes(x = X3, y = X4, colour = Population), size = 3, show.legend = TRUE ) +
  geom_hline(yintercept = 0, linetype="dotted") +
  geom_vline(xintercept = 0, linetype="dotted") +
  labs(title = "PCA of the 4 populations of stickleback based upon biallelic sites,\n100% base resolution", x = "PCA1", y = "PCA2")+
  theme(plot.title = element_text(hjust = 0.5))

PCA0_rev <- ggplot(data = eigenVectors0) +
  background_image(map_loch)+
  geom_point(mapping = aes(x = X3, y = -X4, colour = Population), size = 3, show.legend = TRUE ) +
  geom_hline(yintercept = 0, linetype="dotted") +
  geom_vline(xintercept = 0, linetype="dotted") +
  labs(title = "PCA of the 4 populations of stickleback based upon biallelic sites,\nno exclusion based on missing bases, overlayed with\nLoch na Ciste and surrounding area", x = "PCA1", y = "PCA2")+
  theme(plot.title = element_text(hjust = 0.5))

eigenVectors100 <- eigenVectors100 %>% add_column(Population = "Cist")
eigenVectors100[13:23,23] <- "Obse" 
eigenVectors100[24:35,23] <- "Obsm" 
eigenVectors100[36:45,23] <- "Scad" 
  
combined_graphs <- PCA100 + PCA70 + PCA30 + PCA0
print(combined_graphs)
print(PCA0_rev)

map_loch <- readJPEG("C:/Users/oscar/Downloads/Screenshot 2026-01-30 161455.jpg")
