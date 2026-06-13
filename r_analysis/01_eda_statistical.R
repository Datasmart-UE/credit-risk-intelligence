# ============================================================
# Credit Risk Intelligence — EDA Estadístico en R
# Script 01: Análisis exploratorio con ggplot2
# ============================================================

# Instalar paquetes si no los tienes
# install.packages(c("ggplot2", "dplyr", "tidyr", "corrplot", "GGally"))

library(ggplot2)
library(dplyr)
library(tidyr)
library(corrplot)

# ============================================================
# 1. Cargar datos
# ============================================================
df <- read.csv("data/raw/cs-training.csv")
cat("✅ Datos cargados:", nrow(df), "filas ×", ncol(df), "columnas\n")

# ============================================================
# 2. Resumen estadístico
# ============================================================
cat("\n📊 Resumen estadístico:\n")
print(summary(df))

# ============================================================
# 3. Distribución del target
# ============================================================
df$SeriousDlqin2yrs <- as.factor(df$SeriousDlqin2yrs)

p1 <- ggplot(df, aes(x = SeriousDlqin2yrs, fill = SeriousDlqin2yrs)) +
  geom_bar() +
  scale_fill_manual(values = c("#2ecc71", "#e74c3c")) +
  labs(title = "Distribución del Target — SeriousDlqin2yrs",
       x = "Impagó (1) / No impagó (0)",
       y = "Número de clientes") +
  theme_minimal() +
  theme(legend.position = "none")

ggsave("reports/figures/R_01_target_distribution.png", 
       p1, width = 8, height = 5, dpi = 150)
cat("✅ Gráfico 1 guardado\n")

# ============================================================
# 4. Distribución de edad por target
# ============================================================
p2 <- ggplot(df, aes(x = age, fill = SeriousDlqin2yrs)) +
  geom_histogram(bins = 40, alpha = 0.7, position = "identity") +
  scale_fill_manual(values = c("#2ecc71", "#e74c3c"),
                    labels = c("No impagó", "Impagó")) +
  labs(title = "Distribución de Edad por Target",
       x = "Edad", y = "Frecuencia", fill = "Target") +
  theme_minimal()

ggsave("reports/figures/R_02_age_distribution.png",
       p2, width = 10, height = 5, dpi = 150)
cat("✅ Gráfico 2 guardado\n")

# ============================================================
# 5. DebtRatio vs MonthlyIncome
# ============================================================
df_num <- df %>%
  mutate(SeriousDlqin2yrs = as.numeric(as.character(SeriousDlqin2yrs)))

df_plot <- df_num %>%
  filter(DebtRatio <= quantile(DebtRatio, 0.99, na.rm = TRUE),
         MonthlyIncome <= quantile(MonthlyIncome, 0.99, na.rm = TRUE))

p3 <- ggplot(df_plot, aes(x = MonthlyIncome, y = DebtRatio,
                           color = as.factor(SeriousDlqin2yrs))) +
  geom_point(alpha = 0.3, size = 0.8) +
  scale_color_manual(values = c("#2ecc71", "#e74c3c"),
                     labels = c("No impagó", "Impagó")) +
  labs(title = "DebtRatio vs MonthlyIncome por Target",
       x = "Ingreso Mensual", y = "Ratio de Deuda", color = "Target") +
  theme_minimal()

ggsave("reports/figures/R_03_debt_vs_income.png",
       p3, width = 10, height = 6, dpi = 150)
cat("✅ Gráfico 3 guardado\n")

cat("\n✅ Script 01 completado — 3 gráficos guardados en reports/figures/\n")