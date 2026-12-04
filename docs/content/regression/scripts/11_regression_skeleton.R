# ==========================================================
# Activity 11: Regression — tracing mass into leaf area
# Name:
# Date:
#
# Save this file as scripts/11_regression.R
#
# IN CLASS: ALL the code is written for you. Run it chunk by
# chunk and watch what comes out. The THINK lines are to
# talk about with your neighbour, not to write down.
#
# You do NOT turn this file in. The homework is 11_regression_homework.R
# ==========================================================

# Load libraries -------------------------------------------
library(readxl) # read Excel files
library(tidyverse) # dplyr + ggplot2
library(janitor) # clean_names()

invisible(NULL)


# ---- 1: The study ----------------------------------------
# We picked a tree and took leaves from the SUNNY side and
# from the SHADY side. Each team traced their leaves onto
# paper, cut out the tracings, and weighed them.
#
# A tracing mass is not an area. So we also weighed pieces
# of the SAME paper cut to areas we already knew. That is
# what the regression is for.

# THINK: what is the QUESTION this study is asking?

# THINK: what are the null and the alternative, for
# leaf area and for leaf mass?

# ---- 2: Read the calibration data ------------------------

paper_df <- read_excel("data/paper_area_weights.xlsx") %>%
  clean_names()

paper_df

invisible(NULL)


# ---- 3: The regression -----------------------------------
# We CHOSE the areas and MEASURED the masses, so area goes
# on x and mass goes on y. The thing you measured, with the
# error in it, always goes on the y axis.

paper_df %>%
  ggplot(aes(x = area_cm2, y = mass_g)) +
  geom_point() +
  geom_smooth(method = "lm")

paper_model <- lm(mass_g ~ area_cm2, data = paper_df)

summary(paper_model)

# These numbers are tiny, so R prints them in SCIENTIFIC
# notation. In the Coefficients table you will see:
#
#   (Intercept) -2.058e-03     which is  -0.002058
#   area_cm2     7.660e-03     which is   0.007660
#
# 7.660e-03 means 7.660 x 10^-3: move the decimal point
# three places to the LEFT.
#
# OPTIONAL - if you would rather read plain decimals:
#   options(scipen = 999)     # scientific notation off
#   options(scipen = 0)       # and back on again
# We leave it on, because with it off a tiny p-value
# prints as <0.0000000000000002.

invisible(NULL)


# ---- 4: Are the regression assumptions met? --------------
# All four residual plots in one call
par(mfrow = c(2, 2))
plot(paper_model)

# Put the plotting window back to one panel
par(mfrow = c(1, 1))

# Panel 1  Residuals vs Fitted - straight? equal scatter?
# Panel 2  Normal Q-Q          - misses bell-shaped?
# Panel 3  Scale-Location      - scatter constant?
# Panel 4  Residuals vs Leverage - any one point in charge?

# THINK: are the regression assumptions met? Say what
# you SEE in each of the four plots.

invisible(NULL)


# ---- 5: Turn every tracing mass into a leaf area ---------

# The model says
#     mass = intercept + slope * area
# We have the mass and we want the area, so rearrange:
#     area = (mass - intercept) / slope
#
# Type the two numbers in from the summary() output above,
# written out of scientific notation.

intercept <- -0.002058
slope <- 0.007660

# Paper is sold by mass per square METRE. 1 m2 = 10000 cm2.
slope * 10000

leaf_df <- read_excel("data/2026_09_03_data_sci_leaf_area.xlsx") %>%
  clean_names() %>%
  mutate(area_cm2 = (paper_mass_g - intercept) / slope)

leaf_df

# Some leaves have NA for area - that team never weighed
# their tracings. R keeps the gap instead of inventing a
# number, which is what you want.

invisible(NULL)


# ---- 5b: OPTIONAL - let R hand you the numbers -----------
# You do not have to type the coefficients in. coef() pulls
# them straight out of the model.

coef(paper_model)

# Notice coef() prints plain decimals - there is no
# scientific notation to convert.

# One at a time, by position:
coef(paper_model)[1] # the intercept
coef(paper_model)[2] # the slope

# Or by name, which is harder to get wrong:
coef(paper_model)["(Intercept)"]
coef(paper_model)["area_cm2"]

# So Part 5 could be written with no typed numbers at all.
# This makes a SECOND copy so the rest of the script keeps
# using the version you typed:
leaf_coef_df <- leaf_df %>%
  mutate(
    area_cm2 = (paper_mass_g - coef(paper_model)[1]) /
      coef(paper_model)[2]
  )

# Same answer either way - compare the first three:
head(leaf_df$area_cm2, 3)
head(leaf_coef_df$area_cm2, 3)

# Either way is fine. Typing them in keeps the arithmetic
# visible; coef() means you cannot mistype a digit.

invisible(NULL)


# ---- 6: One value per team per side ----------------------
# Leaves from the same team on the same side are NOT
# independent - they came off the same branch of the same
# tree. Using all 53 leaves as if they were independent is
# PSEUDOREPLICATION.
#
# The fix: average them, so each team gives ONE sunny value
# and ONE shady value.

team_df <- leaf_df %>%
  group_by(teams, shade) %>%
  summarize(
    area_cm2 = mean(area_cm2, na.rm = TRUE),
    mass_g = mean(mass_g, na.rm = TRUE),
    .groups = "drop"
  )

team_df

invisible(NULL)


# ---- 7: Paired t-tests -----------------------------------
# Each team measured BOTH sides of the tree, so sunny and
# shady are paired within a team. A paired test needs one
# row per team, so reshape first.

wide_df <- team_df %>%
  pivot_wider(names_from = shade, values_from = c(area_cm2, mass_g))

wide_df

# Paired t-test on leaf AREA
area_paired_model <- t.test(
  wide_df$area_cm2_shady,
  wide_df$area_cm2_sunny,
  paired = TRUE
)

area_paired_model

# Paired t-test on leaf MASS
mass_paired_model <- t.test(
  wide_df$mass_g_shady,
  wide_df$mass_g_sunny,
  paired = TRUE
)

mass_paired_model

# Note the df. One team has no tracings at all, so the AREA
# test uses 4 teams and the MASS test uses 5.

# THINK: what do you conclude from the two paired
# t-tests - mean difference, t, df, p, and what it
# means for the method?


# ---- Done -------------------------------------------------
# Save this script. Now open 11_regression_homework.R - the
# same recipe on sugar maple leaves. That is the file you
# turn in.
