# ==========================================================
# Activity 12 - HOMEWORK: how fast is YOUR city warming?
# Name:
# Date:
#
# Save as scripts/12_weather_homework.R
# *** THIS IS THE FILE YOU TURN IN. ***
#
# In class you found Duluth's warming rate, for the whole
# year and for summer and winter. Here you run the same
# recipe on a city you pick, and then test whether your
# city's rate is really different from Duluth's.
#
# HOW THIS FILE WORKS
# 1. The QUESTIONS are right below. Answer each one in the
#    # ANSWER: box, as # comments.
# 2. The CODE is below the questions, in numbered sections.
#    The section numbers match your in-class script.
# 3. HELPER CODE is written where something is new.
# 4. Where it says YOUR CODE, copy the same-numbered section
#    from your in-class scripts/12_weather.R. Same code -
#    city_df in place of dlh_df. Use the object names given,
#    because the helper code further down needs them.
#
# You need data/duluth_gsod_1948_2025.csv.gz (from the
# activity page) in your data/ folder, and an internet
# connection to download your city.
# ==========================================================


# ==========================================================
# QUESTIONS
# ==========================================================

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB1. (section 10) Which city and stnid did you pick, and
#      how many years did you get? Northern or southern
#      hemisphere - did you need to swap the season labels?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB2. (sections 4-5) Slope = ____ deg C per year
#      = ____ per DECADE. p = ____  R-squared = ____
#      Is your city warming?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB3. (sections 6-9) Summer = ____ deg C per decade
#      Winter = ____ deg C per decade
#      Does winter warm faster in your city too?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB4. (section H3, step 1) start_year = ____
#      Years used in the comparison = ____
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB5. (section H3, step 4)
#      year row            = ____ (Duluth slope)
#      year:stationmy_city = ____ (the DIFFERENCE)
#      Your city's slope = year + year:stationmy_city
#                        = ____
#      Both in deg C per DECADE = ____ and ____
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB6. (section H3, step 4) p-value on the
#      year:stationmy_city row = ____
#      Below 0.05? If YES the two cities warm at
#      measurably different rates. If NO you cannot tell
#      them apart - even if the numbers look different.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB7. Write one sentence reporting the comparison: both
#      slopes in deg C per decade, the difference, and the
#      p-value.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB8. Using YOUR R-squared from QB2: what fraction of the
#      year-to-year variation does year alone explain?
#      What is the rest? And how can a low R-squared sit
#      next to a small p-value - what is each one telling
#      you?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB9. Duluth in class used 70 years. How many did your
#      station give you, and how many did the H3 comparison
#      use once you matched the years? Why does a longer
#      record make a trend easier to detect?
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# QB10. A significant trend at one place does not prove WHY
#       it is warming. Name one thing that could inflate a
#       single location's trend with nothing to do with
#       global climate - and how you might check for it.
# ANSWER:
#
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # #


# ==========================================================
# CODE
# ==========================================================

# ---- 1 Libraries [HELPER CODE] ---------------------------
library(tidyverse) # dplyr + ggplot2
library(janitor)   # clean_names()
library(GSODR)     # NOAA station data

invisible(NULL)


# ---- 2 and 4 Duluth, from the saved file [HELPER CODE] ---
# You need Duluth's yearly means for section H3. Rather
# than download it again, read the saved copy. This is
# sections 2 and 4 from class, in one go.

dlh_year_df <- read_csv("data/duluth_gsod_1948_2025.csv.gz") %>%
  select(name, yearmoda, year, month, temp) %>%
  group_by(year) %>%
  summarize(temp = mean(temp, na.rm = TRUE))

nrow(dlh_year_df)   # should be 70

invisible(NULL)


# ---- 10 Download your city -------------------------------
# YOUR CODE (copy the city_df download from section 10 in
# class - with YOUR stnid, not Sydney's). Call it city_df.
# Then run dim(city_df).                        -> QB1



invisible(NULL)


# ---- 4 and 5 Your city's warming rate --------------------
# YOUR CODE (copy sections 4 and 5 from class):  -> QB2
#   - summarize city_df to one mean per year. Call it
#     city_year_df.
#   - plot it with geom_smooth(method = "lm")
#   - fit lm(temp ~ year). Call it city_model. summary() it.



invisible(NULL)


# ---- 6 to 9 Your city's seasons --------------------------
# YOUR CODE (copy sections 6, 7, 8 and 9 from class, with
# city_df in place of dlh_df):                   -> QB3
#
# The class labels are NORTHERN hemisphere. SOUTHERN
# hemisphere? Swap them:
#   month %in% c(12, 1, 2) ~ "summer",
#   month %in% c(6, 7, 8)  ~ "winter",



invisible(NULL)


# ---- H3 Is your slope DIFFERENT from Duluth's? -----------
# [HELPER CODE] - this part is new, so it is written for
# you. Two slopes can look different and still not be
# distinguishable. This tests it.

# --- Step 1: match the years ------------------------------
# The two stations do not start in the same year. Compare
# them over the span they SHARE, or a difference in PLACE
# gets mixed up with a difference in YEARS.   -> QB4

start_year <- max(min(dlh_year_df$year), min(city_year_df$year))

start_year

# --- Step 2: label each one, then stack them --------------
# The station column is the whole trick. Stacking alone
# would throw away which rows came from where, so you add
# the label BEFORE you stack.

duluth_labeled_df <- dlh_year_df %>%
  filter(year >= start_year) %>%
  mutate(station = "duluth")

city_labeled_df <- city_year_df %>%
  filter(year >= start_year) %>%
  mutate(station = "my_city")

# bind_rows() puts one data frame UNDERNEATH the other and
# matches columns by NAME - which is why both frames having
# year, temp and station matters.

both_df <- bind_rows(duluth_labeled_df, city_labeled_df)

# Did it work?
both_df %>% count(station)

# --- Step 3: plot both places -----------------------------
both_df %>%
  ggplot(aes(x = year, y = temp, color = station)) +
  geom_point() +
  geom_smooth(method = "lm")

# --- Step 4: test the two slopes --------------------------
# temp ~ year * station fits a SEPARATE SLOPE per station.
# In the Coefficients table:
#   year                - Duluth's slope
#   year:stationmy_city - how much your city's slope DIFFERS
# Your city's slope = year + year:stationmy_city.
# Read the t value and Pr(>|t|) on the year:stationmy_city
# row - the same two columns you read for a t-test.
#                                             -> QB5, QB6
#
# SANITY CHECK: if that row is exactly 0 with p = 1, you are
# still comparing Duluth with Duluth - go back to section 10
# and put in your own stnid.

slope_model <- lm(temp ~ year * station, data = both_df)

summary(slope_model)

invisible(NULL)


# ==========================================================
# Before you hand in: Session > Restart R, then run the
# whole file top to bottom (Ctrl/Cmd + Shift + Enter). It
# must run clean, and every plot must draw.
# ==========================================================
