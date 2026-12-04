# ==========================================================
# Activity 10: T-Tests II — Two-Sample vs. Paired
# Name:
# Date:
#
# Save this file as scripts/10_t_tests_2.R
#
# IN CLASS: run the code and read the output.
#   A2-A6   our leaf data: two-sample and paired,
#           pseudoreplication, the summarize() fix, rerun.
#   A7-A12  sugar maple leaf AREA.
#
# The THINK lines are to talk about with your neighbour,
# not to write down.
#
# You do NOT turn this file in. The homework is 10_t_tests_2_homework.R
# ==========================================================

# Load libraries -------------------------------------------
library(readxl)      # read Excel files
library(tidyverse)   # dplyr + ggplot2 + pivot_wider()
library(janitor)     # clean_names()
library(car)         # leveneTest()

# Load the leaf data ---------------------------------------
leaf_df <-
  read_excel("data/2026_09_03_data_sci_leaf_area.xlsx") %>%
  clean_names()

# Load the sugar maple data --------------------------------
maple_df <-
  read_excel("data/2026_09_02_sugar_maple_leaf_area.xlsx") %>%
  clean_names()


# ##########################################################
# IN CLASS
# ##########################################################

invisible(NULL)


# ---- A2: Two-sample t-test on every leaf ------------------

# Welch's two-sample t-test on the leaf data
leaf_model <- t.test(mass_g ~ shade, data = leaf_df,
                     var.equal = FALSE)
leaf_model

# Pull out t, df, and p for the results sentence
tibble(
  t  = leaf_model$statistic,
  df = leaf_model$parameter,
  p  = leaf_model$p.value
)

# THINK: reject or fail to reject H0? Does the 95% CI
# include zero?

invisible(NULL)


# ---- A3: Where did these leaves come from? ----------------

# How many leaves did each team turn in?
leaf_df %>%
  count(teams, shade) %>%
  pivot_wider(names_from = shade, values_from = n)

# THINK: did every team turn in the same number of
# leaves?

invisible(NULL)


# ---- A4: Paired t-test on every leaf ----------------------

# Number the leaves within each team and side, then put
# the shady and sunny leaf with the same number in one row
leaf_wide_df <- leaf_df %>%
  group_by(teams, shade) %>%
  mutate(leaf_n = row_number()) %>%
  ungroup() %>%
  select(teams, leaf_n, shade, mass_g) %>%
  pivot_wider(names_from = shade, values_from = mass_g) %>%
  mutate(diff = shady - sunny)
leaf_wide_df

# Paired t-test on all the leaves
leaf_paired_model <- t.test(leaf_wide_df$shady,
                            leaf_wide_df$sunny,
                            paired = TRUE)
leaf_paired_model

# THINK: record t, df, and p. Why is shady leaf #1 not
# really a partner for sunny leaf #1?

invisible(NULL)


# ---- A5: Pseudoreplication — the one-line fix -------------

# Those 6 shady leaves all came off ONE tree. They are not
# 6 independent data points. We sampled 5 trees, not 53.
#
# THE FIX: add the averaging step to the END of the chain
# that LOADS the data, keeping the same name (leaf_df) and
# the same column name (mass_g). In your own work you would
# scroll up and edit the load chunk at the top of the file,
# then rerun from there. Here it is again with the two new
# lines, so this script still runs top to bottom:

leaf_df <-
  read_excel("data/2026_09_03_data_sci_leaf_area.xlsx") %>%
  clean_names() %>%
  group_by(teams, shade) %>%
  summarize(mass_g = mean(mass_g),
            .groups = "drop")
leaf_df

invisible(NULL)


# ---- A6: Rerun the same code and compare ------------------

# Park the pseudoreplicated results so we can compare
pseudo_2s     <- leaf_model
pseudo_paired <- leaf_paired_model

invisible(NULL)


# ---- The same two-sample code as A2, not one character
#      changed. Only leaf_df changed.
leaf_model <- t.test(mass_g ~ shade, data = leaf_df,
                     var.equal = FALSE)
leaf_model

invisible(NULL)


# ---- The same reshape + paired code as A4
leaf_wide_df <- leaf_df %>%
  group_by(teams, shade) %>%
  mutate(leaf_n = row_number()) %>%
  ungroup() %>%
  select(teams, leaf_n, shade, mass_g) %>%
  pivot_wider(names_from = shade, values_from = mass_g) %>%
  mutate(diff = shady - sunny)
leaf_wide_df

leaf_paired_model <- t.test(leaf_wide_df$shady,
                            leaf_wide_df$sunny,
                            paired = TRUE)
leaf_paired_model

# All four results side by side
tibble(
  analysis = c("Two-sample, every leaf",
               "Paired, every leaf",
               "Two-sample, team means",
               "Paired, team means"),
  t  = c(pseudo_2s$statistic, pseudo_paired$statistic,
         leaf_model$statistic, leaf_paired_model$statistic),
  df = c(pseudo_2s$parameter, pseudo_paired$parameter,
         leaf_model$parameter, leaf_paired_model$parameter),
  p  = c(pseudo_2s$p.value, pseudo_paired$p.value,
         leaf_model$p.value, leaf_paired_model$p.value)
)

# THINK: what happened to df - did you lose data, or
# stop double-counting it? Look at the SIGN of t too.

invisible(NULL)


# ---- A7: Sugar maple — average per tree and side ----------

# How many leaves from each tree and side?
maple_df %>%
  count(tree, side)

# Average the 2 leaves per tree and side
maple_tree_df <- maple_df %>%
  group_by(tree, side) %>%
  summarize(area = mean(total_area_cm2),
            .groups = "drop")
maple_tree_df

# THINK: why average the two leaves from one side of
# one tree?

invisible(NULL)


# ---- A8: Two-sample — check, then test --------------------

# Normality of each side (tree means)
maple_tree_df %>%
  group_by(side) %>%
  summarize(shapiro_p = shapiro.test(area)$p.value)

# Equal spread?
leveneTest(area ~ side, data = maple_tree_df)

# Welch's two-sample t-test on the tree means
maple_2s_model <- t.test(area ~ side,
                         data = maple_tree_df,
                         var.equal = FALSE)
maple_2s_model

# THINK: assumptions OK? t, df, p?

invisible(NULL)


# ---- A9: The slope plot -----------------------------------

# One line per tree: sunny -> shady
maple_tree_df %>%
  ggplot(aes(x = side, y = area, group = tree)) +
  geom_line() +
  geom_point() +
  scale_x_discrete(limits = c("sunny", "shady"))

# THINK: how many lines go up? Why can this pattern be
# so clear when the two-sample test was borderline?

invisible(NULL)


# ---- A10: Paired — check, then test ------------------------

# One row per tree + the shady - sunny difference
maple_wide_df <- maple_tree_df %>%
  pivot_wider(names_from = side, values_from = area) %>%
  mutate(diff = shady - sunny)
maple_wide_df

# QQ plot of the differences
maple_wide_df %>%
  ggplot(aes(sample = diff)) +
  stat_qq() +
  stat_qq_line()

# Shapiro-Wilk on the differences
shapiro.test(maple_wide_df$diff)

# Paired t-test
maple_paired_model <- t.test(maple_wide_df$shady,
                             maple_wide_df$sunny,
                             paired = TRUE)
maple_paired_model

# THINK: paired t, df, p, and the mean difference. Why
# is the paired test so much stronger here?

invisible(NULL)


# ---- A11: Plot and report the paired result ----------------

# Label with the paired test result
paired_label <- paste0(
  "Paired t-test: t = ",
  round(maple_paired_model$statistic, 2),
  ", df = ", maple_paired_model$parameter, ", ",
  scales::pvalue(maple_paired_model$p.value,
                 add_p = TRUE)
)

# Each tree in grey + mean ± SE in color
maple_results_plot <- maple_tree_df %>%
  ggplot(aes(x = side, y = area)) +
  geom_line(aes(group = tree), color = "grey70") +
  geom_point(color = "grey70") +
  stat_summary(fun.data = mean_se, geom = "errorbar",
               width = 0.1, color = "darkgreen") +
  stat_summary(fun = mean, geom = "point",
               size = 4, color = "darkgreen") +
  scale_x_discrete(limits = c("sunny", "shady")) +
  labs(x = "Side of tree",
       y = "Mean leaf area (cm²)",
       subtitle = paired_label) +
  theme_minimal()
maple_results_plot

# Save it (make a figures/ folder first if you need one)
ggsave("figures/maple_area_paired_plot.png",
       plot = maple_results_plot,
       width = 5, height = 4, dpi = 300)

# THINK: say the results sentence out loud, with your
# numbers in it.

invisible(NULL)


# ---- A12: Rank-based backups -------------------------------

# Mann-Whitney U: two-sample partner
wilcox.test(area ~ side, data = maple_tree_df)

# Wilcoxon signed-rank: paired partner
wilcox.test(maple_wide_df$shady, maple_wide_df$sunny,
            paired = TRUE)

# THINK: which rank-based test misses the effect the
# t-test caught? Would you report these here?


# ---- Done -------------------------------------------------
# Save this script. Now open 10_t_tests_2_homework.R - the
# same maple workflow on leaf MASS. That is the file you
# turn in.
