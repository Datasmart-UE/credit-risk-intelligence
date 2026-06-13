# ============================================================
# Credit Risk Intelligence — Análisis de Supervivencia
# Script 02: Kaplan-Meier por grupos de riesgo
# ============================================================

# install.packages(c("survival", "survminer", "dplyr"))

library(survival)
library(survminer)
library(dplyr)

# ============================================================
# 1. Cargar y preparar datos
# ============================================================
df <- read.csv("data/raw/cs-training.csv")

# Limpiar datos
df <- df %>%
  filter(age > 0, age <= 100) %>%
  filter(!is.na(MonthlyIncome)) %>%
  mutate(
    # Grupos de edad
    age_group = case_when(
      age < 35  ~ "Joven (<35)",
      age < 50  ~ "Adulto (35-50)",
      age < 65  ~ "Maduro (50-65)",
      TRUE      ~ "Senior (65+)"
    ),
    # Grupos de utilización de crédito
    util_group = case_when(
      RevolvingUtilizationOfUnsecuredLines <= 0.3  ~ "Bajo (0-30%)",
      RevolvingUtilizationOfUnsecuredLines <= 0.7  ~ "Medio (30-70%)",
      RevolvingUtilizationOfUnsecuredLines <= 1.0  ~ "Alto (70-100%)",
      TRUE                                          ~ "Extremo (>100%)"
    ),
    # Tiempo simulado (meses hasta evento)
    time = ifelse(SeriousDlqin2yrs == 1, 
                  sample(1:24, n(), replace = TRUE), 24),
    event = SeriousDlqin2yrs
  )

cat("✅ Datos preparados:", nrow(df), "registros\n")

# ============================================================
# 2. Kaplan-Meier por grupo de edad
# ============================================================
fit_age <- survfit(Surv(time, event) ~ age_group, data = df)

p1 <- ggsurvplot(
  fit_age,
  data = df,
  palette = c("#e74c3c", "#3498db", "#2ecc71", "#f39c12"),
  legend.title = "Grupo de edad",
  title = "Curvas de Supervivencia por Grupo de Edad",
  xlab = "Tiempo (meses)",
  ylab = "Probabilidad de no impago",
  risk.table = FALSE,
  conf.int = TRUE,
  ggtheme = theme_minimal()
)

ggsave("reports/figures/R_04_survival_age.png",
       plot = p1$plot, width = 10, height = 6, dpi = 150)
cat("✅ Gráfico Kaplan-Meier por edad guardado\n")

# ============================================================
# 3. Kaplan-Meier por utilización de crédito
# ============================================================
df_util <- df %>% filter(util_group != "Extremo (>100%)")

fit_util <- survfit(Surv(time, event) ~ util_group, data = df_util)

p2 <- ggsurvplot(
  fit_util,
  data = df_util,
  palette = c("#2ecc71", "#f39c12", "#e74c3c"),
  legend.title = "Uso de crédito",
  title = "Curvas de Supervivencia por Utilización de Crédito",
  xlab = "Tiempo (meses)",
  ylab = "Probabilidad de no impago",
  risk.table = FALSE,
  conf.int = TRUE,
  ggtheme = theme_minimal()
)

ggsave("reports/figures/R_05_survival_utilization.png",
       plot = p2$plot, width = 10, height = 6, dpi = 150)
cat("✅ Gráfico Kaplan-Meier por utilización guardado\n")

cat("\n✅ Script 02 completado — 2 gráficos guardados en reports/figures/\n")