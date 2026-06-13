library(ggplot2)
library(dplyr)

df <- read.csv("data/raw/cs-training.csv")

df <- df %>%
  filter(age > 0, age <= 100) %>%
  mutate(
    SeriousDlqin2yrs = as.factor(SeriousDlqin2yrs),
    age_group = case_when(
      age < 35  ~ "Joven",
      age < 50  ~ "Adulto",
      age < 65  ~ "Maduro",
      TRUE      ~ "Senior"
    )
  )

cat("Datos cargados:", nrow(df), "registros\n")

impago_edad <- df %>%
  group_by(age_group) %>%
  summarise(
    tasa_impago = mean(as.numeric(as.character(SeriousDlqin2yrs))) * 100,
    n = n()
  ) %>%
  arrange(tasa_impago)

p1 <- ggplot(impago_edad, aes(x = reorder(age_group, tasa_impago),
                               y = tasa_impago, fill = tasa_impago)) +
  geom_col(width = 0.6) +
  geom_text(aes(label = paste0(round(tasa_impago, 1), "%")),
            hjust = -0.2, fontface = "bold", size = 4) +
  scale_fill_gradient(low = "#2ecc71", high = "#e74c3c") +
  coord_flip() +
  labs(title = "Tasa de Impago por Grupo de Edad",
       x = "Grupo de edad",
       y = "Tasa de impago (%)") +
  theme_minimal() +
  theme(legend.position = "none",
        plot.title = element_text(face = "bold", size = 14)) +
  ylim(0, max(impago_edad$tasa_impago) * 1.2)

ggsave("reports/figures/R_06_impago_por_edad.png",
       p1, width = 10, height = 6, dpi = 150)
cat("Grafico 1 guardado\n")

df_util <- df %>%
  filter(RevolvingUtilizationOfUnsecuredLines <= 1)

p2 <- ggplot(df_util, aes(x = SeriousDlqin2yrs,
                           y = RevolvingUtilizationOfUnsecuredLines,
                           fill = SeriousDlqin2yrs)) +
  geom_boxplot(alpha = 0.8, outlier.alpha = 0.3) +
  scale_fill_manual(values = c("#2ecc71", "#e74c3c")) +
  scale_x_discrete(labels = c("No impago", "Impago")) +
  labs(title = "Utilizacion de Credito por Target",
       x = "Target",
       y = "Utilizacion de credito (0-1)") +
  theme_minimal() +
  theme(legend.position = "none",
        plot.title = element_text(face = "bold", size = 14))

ggsave("reports/figures/R_07_utilization_boxplot.png",
       p2, width = 8, height = 6, dpi = 150)
cat("Grafico 2 guardado\n")

cat("Script 03 completado\n")