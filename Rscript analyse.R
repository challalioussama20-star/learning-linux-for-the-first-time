# Exemple simple : comparaison de deux groupes et graphique avec ggplot2
library(ggplot2)

df <- data.frame(
  groupe = rep(c("Controle", "Groupe_A"), each = 5),
  valeur = c(12.1, 11.8, 12.5, 11.9, 12.2, 16.4, 17.1, 15.9, 16.8, 17.3)
)

# Statistiques descriptives par groupe
aggregate(valeur ~ groupe, data = df, FUN = function(x) c(moy = mean(x), sd = sd(x)))

# Test statistique (test de Student / Welch)
t.test(valeur ~ groupe, data = df)

# Graphique
ggplot(df, aes(x = groupe, y = valeur, fill = groupe)) +
  geom_boxplot() +
  geom_jitter(width = 0.1) +
  theme_minimal() +
  labs(title = "Comparaison entre groupes", x = "Groupe", y = "Mesure")
