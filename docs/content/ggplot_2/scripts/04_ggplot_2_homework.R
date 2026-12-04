# ==========================================================
# Activity 04 - HOMEWORK: find your own dataset and plot it
# Name:
# Date:
#
# Save as scripts/04_ggplot_2_homework.R
# *** THIS IS THE FILE YOU TURN IN. ***
#
# In class you took the leaf recipes and used them on data
# you had never seen - the Palmer penguins. Now you do it
# again on a dataset YOU pick, with no one telling you
# which plot to make.
#
# HOW THIS FILE WORKS
# 1. The QUESTIONS are right below. Answer each one in the
#    # ANSWER: box, as # comments (start every line with #).
# 2. The CODE is below the questions, in numbered sections.
#    The section numbers match your in-class script, and
#    each section says which questions it unlocks.
# 3. HELPER CODE is written for you where something is new.
# 4. Where it says YOUR CODE, copy the same-numbered section
#    from your in-class scripts/04_ggplot_2.R and swap in
#    your data frame (my_df) and your own column names.
#
# Your data frame is always called my_df, so the class code
# only needs the column names changed.
# ==========================================================


# ==========================================================
# QUESTIONS
# ==========================================================

# ---- E1 · Find your own dataset (5 pts) ------------------

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB1. (section 1) Which dataset did you pick, and where
#      did it come from (FSA package, Kaggle link, ...)?
#      How many rows and columns does it have?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB2. (section 1) List the columns. Which are numbers
#      (<dbl> or <int>) and which are groups (<chr> or
#      <fct>)? What does one row stand for (one fish? one
#      sighting? one year?)
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB3. (section 2) Describe your plot in one or two
#      sentences: what is on each axis, and what pattern
#      do you see?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB4. (section 4) From your histogram or density plot: is
#      the numeric column you picked one hump or more than
#      one? Roughly symmetric, or with a long tail to one
#      side?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# ---- E2 · Explain your choice (5 pts) --------------------

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB5. Why did you pick an XY plot or a categorical plot for
#      this dataset? What did the columns look like that
#      made that the right choice? (2-3 sentences)
# ANSWER:
#
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB6. (section 1b) Name one thing about this dataset that
#      surprised you, or that you would want to check before
#      trusting it - missing values (NA's in summary())?
#      a weird outlier? too few rows in one group?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #


# ==========================================================
# CODE
# ==========================================================

# ---- 1 Libraries and YOUR dataset  -> QB1, QB2 -----------
# [HELPER CODE] Pick ONE option. Leave the other commented
# out (# at the start of each line).
library(tidyverse)
library(janitor)

# OPTION A - a fish dataset from the FSA package.
#   Install FSA once, in the Console: install.packages("FSA")
#   ChinookArg = length (tl, cm) and weight (w, kg) of
#   Chinook salmon from three places in Argentina/Chile.
#   To see the others: data(package = "FSA")
#   e.g. Mirex (contaminant levels in Lake Ontario salmon).
library(FSA)
my_df <- ChinookArg %>%
  as_tibble()

# OPTION B - a .csv you downloaded from Kaggle (UFO
#   sightings, Bigfoot sightings, anything else) into your
#   data/ folder. Change the file name to yours:
# my_df <- read_csv("data/your_file_name.csv") %>%
#   clean_names()

glimpse(my_df)

invisible(NULL)


# ---- 1b Check before you trust it  -> QB6 ----------------
# [HELPER CODE] summary() shows the min, max, and mean of
# every numeric column, and how many NA's (blanks) each has
summary(my_df)

# [HELPER CODE] how many rows in each group? Change loc to
# your own group column (delete this if you have none).
my_df %>%
  count(loc)

invisible(NULL)


# ---- 2 One simple plot  -> QB3, QB5 ----------------------
# Pick the plot that fits YOUR columns (see QB2):
#   two numeric columns          -> XY scatter
#   a group column + a number    -> boxplot + jitter
#
# The class versions, for penguins (do not uncomment them):
#
# penguins_df %>%
#   ggplot(aes(x = flipper_length_mm, y = body_mass_g,
#              color = species)) +
#   geom_point(alpha = 0.7, size = 2) +
#   labs(x = "Flipper Length (mm)", y = "Body Mass (g)",
#        color = "Species") +
#   theme_minimal()
#
# penguins_df %>%
#   ggplot(aes(x = species, y = body_mass_g, fill = species)) +
#   geom_boxplot(alpha = 0.6, outlier.shape = NA) +
#   geom_jitter(width = 0.15, alpha = 0.4) +
#   labs(x = "Species", y = "Body Mass (g)") +
#   theme_minimal() +
#   theme(legend.position = "none")
#
# YOUR CODE: copy ONE of them, change penguins_df to my_df,
# swap in your column names, and write real axis labels
# (with units). Store it as my_plot, then type my_plot on
# its own line to draw it.



invisible(NULL)


# ---- 4 The shape of one numeric column  -> QB4 -----------
# YOUR CODE: copy the histogram (or density) from section 4
# of class. Change penguins_df to my_df and body_mass_g to
# one numeric column of yours. Pick a sensible binwidth -
# try a few!



invisible(NULL)


# ---- 6 Save your plot ------------------------------------
# YOUR CODE: ggsave() my_plot as "figures/04_my_dataset.png"
# at dpi = 300 (copy the ggsave() from class section 6)



invisible(NULL)


# ==========================================================
# Before you hand in: Session > Restart R, then run the
# whole file top to bottom (Ctrl/Cmd + Shift + Enter). It
# must run clean, your plots must draw, and
# figures/04_my_dataset.png must exist.
# ==========================================================
