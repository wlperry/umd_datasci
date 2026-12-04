# ==========================================================
# Activity 30 - HOMEWORK: one species, five sites
# Name:
# Date:
#
# Save as scripts/30_pca_possum_homework.R
# *** THIS IS THE FILE YOU TURN IN. ***
#
# In class you ran a PCA on all 103 possums and found that
# PC2 (ears-and-feet vs tail) split the two species with no
# overlap. Then PERMANOVA confirmed it.
#
# Here you keep ONLY the short-eared possum, Trichosurus
# caninus - the five NSW and Queensland sites. One species,
# five places. Do the sites differ? And if they do, is it
# in SIZE (like the sites in Module 24) or in SHAPE (like
# the two species today)?
#
# HOW THIS FILE WORKS
# 1. The QUESTIONS are right below. Answer each one in the
#    # ANSWER: box, as # comments.
# 2. The CODE is below the questions, in numbered sections.
#    The section numbers match your in-class script.
# 3. HELPER CODE is written where something is new.
# 4. Where it says YOUR CODE, copy the same-numbered section
#    from your in-class scripts/30_pca_possum.R. Same code -
#    only the data changed. Where the comment says so,
#    change `species` to `site_name`.
#
# Class numbers, for comparing (all 103 possums, 2 species):
#   PC1 43.8% (size), PC2 22.0% (ears-and-feet vs tail)
#   PERMANOVA by species: F = 25.4, R2 = 0.20, p = 0.001
#   betadisper: p = 0.078
# ==========================================================


# ==========================================================
# QUESTIONS
# ==========================================================

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB1. (section 1) How many short-eared possums are left?
#      How many at each of the five sites? Which site has
#      the fewest animals?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB2. (section 3) In class, ear_l and foot_l were the
#      strongest pair (0.78). What is the ear_l - foot_l
#      correlation within this one species? Why might it
#      have dropped so much? (Hint: in class, what made
#      long ears and long feet go together?)
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB3. (section 4) What % does PC1 hold? PC2? PC1 + PC2?
#      Compare PC2 with class (22.0%). Bigger or smaller?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB4. (section 5) Read the loadings. Do all nine PC1
#      loadings share a sign? Give PC1 a name. Which
#      measurements load most strongly on PC2, and in which
#      directions? Is it the same PC2 as in class?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB5. (sections 6 and 7) Look at your plot coloured by
#      site and your table of means. Which site sits at the
#      big end of PC1, and which at the small end? Do the
#      sites separate along PC1, along PC2, or both?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB6. (section 7) In Module 24, Byrangery had the longest
#      possums of all seven sites. Does your table agree?
#      Give Byrangery's mean total_l and mean PC1.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB7. (section 10) Report the PERMANOVA for site: F, both
#      degrees of freedom, R2 and p. Do the five sites
#      differ?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB8. (section 11) Give the betadisper p-value. Does the
#      PERMANOVA's equal-spread assumption hold? Why does
#      that matter for trusting QB7?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB9. In class the two SPECIES differed in SHAPE (PC2).
#      Here the five SITES of one species differ mostly in
#      ... what? In two or three sentences: why might size
#      change from place to place while shape stays with
#      the species?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB10. Three or four sentences, written as a results
#       paragraph like the one on the activity page: how
#       many possums and sites, % for PC1 and PC2, what each
#       axis means, the PERMANOVA (F, df, R2, p) and the
#       betadisper check.
# ANSWER:
#
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #


# ==========================================================
# CODE
# ==========================================================

# ---- 1 Libraries and data, short-eared possums only ------
# [HELPER CODE] Same files as class. The filter() line is
# the only new thing. Because the data is still called
# possum_df, your class code works unchanged.
library(tidyverse)
library(plotly)
library(ggrepel)
library(vegan)

sites <- read_csv("data/possum_sites.csv")

possum_df <- read_csv("data/possum.csv") %>%
  left_join(sites, by = "site") %>%
  drop_na(foot_l) %>%
  filter(species == "caninus")

possum_df %>% count(site_name)    # -> QB1

invisible(NULL)


# ---- 3 Nine measurements and their correlations ----------
# YOUR CODE (copy section 3 from class):  -> QB2



invisible(NULL)


# ---- 4 Run the PCA ---------------------------------------
# YOUR CODE (copy section 4 from class):  -> QB3



invisible(NULL)


# ---- 5 The loadings --------------------------------------
# YOUR CODE (copy section 5 from class):  -> QB4



invisible(NULL)


# ---- 6 The scores plot -----------------------------------
# YOUR CODE (copy section 6 from class, but colour by
# site_name instead of species):  -> QB5



invisible(NULL)


# ---- 7 Means for each site -------------------------------
# YOUR CODE (copy section 7 from class, but group_by
# site_name instead of species). Add mean_PC2 = mean(PC2)
# next to mean_PC1.  -> QB5, QB6



invisible(NULL)


# ---- 9 The biplot [HELPER CODE] --------------------------
# The class biplot, coloured by site. Run it. Which arrows
# point along the direction the sites spread out?
arrows_df <- as_tibble(possum_pca$rotation[, 1:2], rownames = "measure") %>%
  mutate(PC1 = PC1 * 4,
         PC2 = PC2 * 4)

ggplot(possum_scores_df, aes(x = PC1, y = PC2)) +
  geom_point(aes(colour = site_name), alpha = 0.6) +
  geom_segment(data = arrows_df,
               aes(x = 0, y = 0, xend = PC1, yend = PC2),
               arrow = arrow(length = unit(0.2, "cm"))) +
  geom_text_repel(data = arrows_df,
                  aes(x = PC1, y = PC2, label = measure), size = 3.2) +
  coord_equal()

invisible(NULL)


# ---- 10 PERMANOVA by site --------------------------------
# YOUR CODE (copy section 10 from class, but test
# site_name instead of species):  -> QB7



invisible(NULL)


# ---- 11 Check the spread ---------------------------------
# YOUR CODE (copy section 11 from class, but use
# possum_df$site_name instead of possum_df$species):  -> QB8



invisible(NULL)


# ==========================================================
# Before you hand in: Session > Restart R, then run the
# whole file top to bottom. It must run clean, and both
# plots must draw.
# ==========================================================
