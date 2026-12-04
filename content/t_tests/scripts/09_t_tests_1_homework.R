# ==========================================================
# Activity 09 - HOMEWORK: check the assumptions for the
#               sugar maple leaves
# Name:
# Date:
#
# Save as scripts/09_t_tests_1_homework.R
#
# *** THIS IS THE FILE YOU TURN IN. ***
#
# In class you checked the assumptions for OUR leaf data,
# then ran Welch's t-test. Here you check the assumptions
# yourself for the SUGAR MAPLE leaves. Assumptions only -
# no t-test yet. We run the sugar maple t-tests (two-sample
# AND paired) in T-Tests II.
#
# HOW THIS FILE WORKS
# 1. The code runs top to bottom in numbered sections. The
#    numbers match the A-sections of your in-class script
#    scripts/09_t_tests_1.R (B2 matches A2, and so on).
# 2. Where it says YOUR CODE, copy the matching in-class
#    chunk and change what needs changing. Things that are
#    different:
#      - the data frame is maple_df
#      - the groups are in a column called `side`
#      - mass is much bigger (check your histogram binwidth!)
# 3. Every chunk needs a # comment saying what it does.
# 4. Answer every QB box. Type after "ANSWER:" and start
#    every line with #
#
# It must run top to bottom (Ctrl/Cmd + Shift + Enter) with
# no errors before you hand it in.
# ==========================================================

# Load libraries -------------------------------------------
library(readxl)      # read Excel files
library(tidyverse)   # dplyr + ggplot2
library(janitor)     # clean_names()
library(car)         # leveneTest()

# Load the sugar maple data --------------------------------
maple_df <-
  read_excel("data/2026_09_02_sugar_maple_leaf_area.xlsx") %>%
  clean_names()

glimpse(maple_df)


# ---- B2: Descriptive stats  (copy A2) --------------------
# YOUR CODE: n, mean, and SD of mass_g for each side


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB1. How far apart are the two means?
#      Which side has the bigger SD?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- B3: Hypotheses  (no code) ----------------------------

# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB2. H0 and HA for sugar maple leaf mass, in words AND
#      symbols. One- or two-tailed? Alpha?
# ANSWER:
# H0:
# HA:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- B4: Normality — stacked histograms  (copy A4) -------
# YOUR CODE: histograms of mass_g, stacked with ncol = 1


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB3. Each side: bell-shaped, or a long tail?
#      What binwidth did you use, and why?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- B5: Normality — box plot and QQ plot  (copy A5) -----
# YOUR CODE: box plot of mass_g by side


# YOUR CODE: QQ plot of mass_g for each side


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB4. Do the dots follow the line on each side?
#      Where (if anywhere) do they bend away?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- B6: Normality — Shapiro-Wilk test  (copy A6) --------
# YOUR CODE: Shapiro-Wilk p-value for each side


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB5. p for each side? Normal or not?
#      Does it agree with your QQ plots?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- B7: Equal variance — Levene's test  (copy A7) -------
# YOUR CODE: Levene's test for mass_g by side


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB6. F and p? Equal spread or not?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- B8: Now check leaf AREA (total_area_cm2) ------------
# One more change: the variable. Same checks as B2, B4-B7.

# YOUR CODE: n, mean, and SD of total_area_cm2 for each side


# YOUR CODE: stacked histograms of total_area_cm2


# YOUR CODE: QQ plot of total_area_cm2 for each side


# YOUR CODE: Shapiro-Wilk p-value of total_area_cm2 for
#            each side


# YOUR CODE: Levene's test for total_area_cm2 by side


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB7. Is leaf area normal enough for a t-test on each
#      side? Equal spread? Compare the shady and sunny
#      means — which side has bigger leaves?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- B9: Look at the design  (new) ------------------------
# YOUR CODE: count how many leaves came from each tree and
#            side (hint: maple_df %>% count(tree, side))


# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB8. Every tree has leaves from BOTH the sunny and the
#      shady side, and 2 leaves from each side.
#      a) Are the 2 leaves from one side of one tree really
#         independent of each other? Why or why not?
#      b) Why might it matter that the same tree gives us
#         both a sunny and a shady value?
#      (We come back to both next lecture.)
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- B10: Your decision ---------------------------------

# # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB9. Put your checks together. For leaf MASS and for
#      leaf AREA: is a t-test OK, or would you switch to
#      a rank-based test? Which results (QQ plot,
#      Shapiro-Wilk, Levene's) back up your decision?
#      Next lecture we run the tests — so this decision
#      comes first.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- Before you hand in -----------------------------------
# Session > Restart R, then run the whole script top to
# bottom (Ctrl/Cmd + Shift + Enter) and make sure there are
# no errors.
