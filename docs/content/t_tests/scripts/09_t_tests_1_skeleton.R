# ==========================================================
# Activity 09: T-Tests I — Setting Up the Test
# Name:
# Date:
#
# Save this file as scripts/09_t_tests_1.R
#
# IN CLASS: run the leaf code, section by section, as you
# work through the activity page. The THINK lines are to
# talk about with your neighbour, not to write down.
#
# You do NOT turn this file in. The homework is 09_t_tests_1_homework.R
# ==========================================================

# Load libraries -------------------------------------------
library(readxl)      # read Excel files
library(tidyverse)   # dplyr + ggplot2
library(janitor)     # clean_names()
library(car)         # leveneTest()

# Load the leaf data ---------------------------------------
leaf_df <-
  read_excel("data/2026_09_03_data_sci_leaf_area.xlsx") %>%
  clean_names()

glimpse(leaf_df)


# ##########################################################
# IN CLASS: leaf data (leaf_df, groups in `shade`)
# ##########################################################

invisible(NULL)


# ---- A2: Descriptive stats --------------------------------

# Mean and SD of leaf mass for each side
leaf_df %>%
  group_by(shade) %>%
  summarize(
    n    = sum(!is.na(mass_g)),
    mean = mean(mass_g, na.rm = TRUE),
    sd   = sd(mass_g, na.rm = TRUE)
  )

# THINK: how far apart are the two means, and which
# side spreads wider?

invisible(NULL)


# ---- A3: Hypotheses ---------------------------------------

# THINK: say H0 and HA out loud, in words and in
# symbols. One- or two-tailed?

# ---- A4: Normality — stacked histograms -------------------

# Histograms of leaf mass, one on top of the other
leaf_df %>%
  ggplot(aes(x = mass_g)) +
  geom_histogram(binwidth = 0.05) +
  facet_wrap(~shade, ncol = 1)

# THINK: each side - roughly bell-shaped, or a long
# tail?

invisible(NULL)


# ---- A5: Normality — box plot and QQ plot -----------------

# Box plot of leaf mass by side
leaf_df %>%
  ggplot(aes(x = shade, y = mass_g)) +
  geom_boxplot()

# QQ plot of leaf mass for each side
leaf_df %>%
  ggplot(aes(sample = mass_g)) +
  stat_qq() +
  stat_qq_line() +
  facet_wrap(~shade)

# THINK: do the dots follow the line? Where do they
# bend away?

invisible(NULL)


# ---- A6: Normality — Shapiro-Wilk test --------------------

# Shapiro-Wilk p-value for each side
leaf_df %>%
  group_by(shade) %>%
  summarize(shapiro_p = shapiro.test(mass_g)$p.value)

# THINK: is each side normal enough (p > 0.05)?

invisible(NULL)


# ---- A7: Equal variance — Levene's test -------------------

# Levene's test for equal variance
leveneTest(mass_g ~ shade, data = leaf_df)

# THINK: equal spread or not? We use Welch either way
# - why is that the safe choice?

invisible(NULL)


# ---- A8: Welch's t-test -----------------------------------

# Welch's two-sample t-test
leaf_model <- t.test(mass_g ~ shade, data = leaf_df,
                     var.equal = FALSE)
leaf_model

# THINK: t, df, and p. Do you reject H0 or fail to
# reject it?


# ---- Done -------------------------------------------------
# Save this script. Now open 09_t_tests_1_homework.R - that
# is the file you turn in.
