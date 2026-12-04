# ==========================================================
# Activity 02 - Project Design and Graphing Data
# Name:
# Date:
#
# Save as scripts/02_meeting_r.R
#
# HOW THIS FILE WORKS
# - Each section matches a Part on the activity page.
# - Type the code from the activity into the blank space
#   under each section, then run it (Ctrl/Cmd + Enter).
#   Type it - don't paste. Typing is how it sticks.
# - Start every chunk you type with a short # comment
#   saying what it does.
# - THINK lines are for talking over with your neighbour.
#   Nothing to write down; nothing graded.
# - The explanations are on the activity page, not here.
#
# You do NOT turn this file in. The homework is
# 02_meeting_r_homework.R
# ==========================================================


# ---- 1 Set up R and Positron -----------------------------
# No code - read Part 1 on the activity page.
# THINK: In the Console, type 1 + 1 and press Enter.
#        Where did the answer appear?

invisible(NULL)


# ---- 2 Build your project folder -------------------------
# No code - make data/, scripts/, figures/ and save this
# file into scripts/.
# THINK: Why is "data/leaf.xlsx" better than a full path
#        like "C:/Users/me/Desktop/leaf.xlsx"?

invisible(NULL)


# ---- 3 How R works ---------------------------------------
# The calculator and <- warm-ups go in the Console.
# Type the "Run this in your Script" parts here:
#   - the leaf_mass vector and mean()
#   - the mass_g and shade vectors, length(), class()



# THINK: What does 2 ^ 10 return? What does ^ do?
# THINK: Which of these names are valid in R?
#        leaf_mass  3rd_leaf  Petiole_mm  my.leaf.data  shade
# THINK: What happens if you type sunny without quotes?

invisible(NULL)


# ---- 4 Packages and libraries ----------------------------
# install.packages() goes in the Console, ONCE.
# Type the three library() lines here:



# THINK: What error do you get if you forget
#        library(readxl)?

invisible(NULL)


# ---- 5 Load the leaf data --------------------------------
# read_excel() into leaf_df, piped into clean_names()
# Then the read_csv() version into leaf_csv_df
# Then pull one column with $



invisible(NULL)


# ---- 6 Take a first look ---------------------------------
# glimpse() the data



# THINK: What type does R report for shade - <chr> or
#        <dbl>? What about mass_g?

invisible(NULL)


# ---- 7 The pipe %>% --------------------------------------
# leaf_df, THEN names(); leaf_df, THEN glimpse()



invisible(NULL)


# ---- 8 Your first plot -----------------------------------
# a) geom_point() of mass_g by shade
# b) boxplot + jitter + labs()
# c) Your turn: the same plot for thickness_mm
# d) store it as mass_plot, then ggsave() it to figures/



# THINK: Do sunny or shady leaves tend to be thicker?
# THINK: Why does geom_jitter() come AFTER geom_boxplot()?

invisible(NULL)


# ---- 9 Review and checkpoint -----------------------------
# Run the whole file top to bottom: Ctrl/Cmd + Shift + Enter
# THINK: Did it run clean? If not, read the error out loud.

invisible(NULL)


# ---- 10 Going further (optional) -------------------------
# Scatter plots, trend lines, violins, facets, themes.
# Keep adding them here if you finish early.



invisible(NULL)
