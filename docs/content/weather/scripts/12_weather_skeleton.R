# ==========================================================
# Activity 12 - Weather Data & Regressions
# Name:
# Date:
#
# Save this file as scripts/12_weather.R
#
# HOW THIS FILE WORKS
# - Each numbered section matches a Part on the activity
#   page. The code is already written. Run it chunk by chunk.
# - The THINK lines are to talk about with your neighbour,
#   not to answer here. Nothing in this file is graded.
#
# You do NOT turn this file in. The homework is
# 12_weather_homework.R
# ==========================================================

# Install these two once, from the Console:
# install.packages("GSODR")
# install.packages("nasapower")
#
# Loading GSODR prints a notice that the GSOD data retired
# in Aug 2025. That is EXPECTED - not an error. The
# historical archive still downloads fine.

# Load libraries -------------------------------------------
library(tidyverse) # dplyr + ggplot2
library(janitor) # clean_names()
library(GSODR) # NOAA station data - Duluth, in class # it has been mothballed so had to switch
library(nasapower) # NASA data by lat/long - another source, example only

invisible(NULL)


# ---- 1: Download the Duluth record -----------------------
# clean_names() makes every column lower case, so you never
# have to think about NOAA's CAPITALS again.
#
# NOAA has no files for 1965-1972. Ask for a missing year
# and get_GSOD() stops with "The file downloads have
# failed". So c() glues two year ranges together around
# the gap: 1948-1964 and 1973-2025. That is 70 years.
# The hole shows up in your plots, which is honest - real
# archives have gaps, and the regression does not care.
#
# This takes a minute - 70 years of daily records.
duluth_df <- get_GSOD(years = c(1948:1964, 1973:2025),
                      station = "727450-14913") %>%
  clean_names()

# NOAA down, or the download keeps failing? Put
# duluth_gsod_1948_2025.csv.gz (activity page) in your
# data/ folder and run this line instead - same rows:
# duluth_df <- read_csv("data/duluth_gsod_1948_2025.csv.gz")

# How big is it, and what is in it?
dim(duluth_df)

names(duluth_df)[13:18]

invisible(NULL)


# ---- 2: Trim to what you need ----------------------------

# Keep only the columns we actually use
dlh_df <- duluth_df %>%
  select(name, yearmoda, year, month, temp)

head(dlh_df, 3)

invisible(NULL)


# ---- 3: Plot the raw daily data --------------------------

# Every single daily temperature
dlh_df %>%
  ggplot(aes(x = yearmoda, y = temp)) +
  geom_point(alpha = 0.2, size = 0.5)

# THINK: can you see a warming trend in this cloud of
# daily points? Why not?

invisible(NULL)


# ---- 4: Summarize to one mean per year -------------------

# Mean temperature per year
dlh_year_df <- dlh_df %>%
  group_by(year) %>%
  summarize(temp = mean(temp, na.rm = TRUE))

head(dlh_year_df, 3)

nrow(dlh_year_df)

# Yearly means with the regression line
dlh_year_df %>%
  ggplot(aes(x = year, y = temp)) +
  geom_point() +
  geom_smooth(method = "lm")

# THINK: the trend is suddenly visible. What did
# summarizing remove, and what did it keep?

invisible(NULL)


# ---- 5: Fit the trend and read the rate ------------------
# slope     = Coefficients, year row, Estimate column
# p-value   = Coefficients, year row, Pr(>|t|)
# R-squared = Multiple R-squared, near the bottom

# Temperature predicted by year
dlh_year_model <- lm(temp ~ year, data = dlh_year_df)

summary(dlh_year_model)

# THINK: is Duluth warming or cooling? The rate per
# DECADE is the slope x 10.

# THINK: R-squared is small but p is tiny. What is each
# one telling you?

# THINK: the intercept is about -49 deg C. Why is that
# number meaningless here?

invisible(NULL)


# ---- 6: Label each day with a season ---------------------
# NORTHERN hemisphere seasons.
# South of the equator you must SWAP summer and winter.

dlh_season_df <- dlh_df %>%
  mutate(
    season = case_when(
      month %in% c(6, 7, 8) ~ "summer",
      month %in% c(12, 1, 2) ~ "winter",
      TRUE ~ "shoulder"
    )
  )

# Did it work?
dlh_season_df %>% count(season)

# THINK: run this same code on Melbourne, Australia
# (latitude -37.7). What would be wrong with the labels?

invisible(NULL)


# ---- 7: Summarize by year AND season ---------------------

# Drop the shoulder, then one mean per year per season
season_year_df <- dlh_season_df %>%
  filter(season != "shoulder") %>%
  group_by(year, season) %>%
  summarize(temp = mean(temp, na.rm = TRUE), .groups = "drop")

head(season_year_df, 4)

nrow(season_year_df)

invisible(NULL)


# ---- 8: Plot both seasons --------------------------------
# color = season inside aes() colors the points AND makes
# geom_smooth() fit a separate line for each season.

season_year_df %>%
  ggplot(aes(x = year, y = temp, color = season)) +
  geom_point() +
  geom_smooth(method = "lm")

# THINK: which line is STEEPER? Why is steepness the
# thing to compare, and not which band sits higher?

invisible(NULL)


# ---- 9: A model for each season --------------------------

# Summer only
summer_df <- season_year_df %>%
  filter(season == "summer")

summer_model <- lm(temp ~ year, data = summer_df)
summary(summer_model)

# Winter only
winter_df <- season_year_df %>%
  filter(season == "winter")

winter_model <- lm(temp ~ year, data = winter_df)
summary(winter_model)

# THINK: which season warms faster, and by how much?
# THINK: why does an annual mean HIDE that? Name one
# biological thing that depends on winter temperature
# but not on the annual average.

# THINK: say the results sentence for the annual trend
# out loud - slope with units, per-decade rate, p, R2.

invisible(NULL)


# ---- 10: Pick a place of your own ------------------------
# Same analysis, somewhere else - using the SAME GSODR
# package you just used, so you get a long station record
# to compare against Duluth's.

# --- What GSOD actually has, for any country --------------
# GSODR ships a table of EVERY station in the world and the
# years each one covers. Put YOUR country in the filter, in
# CAPITALS.

load(system.file("extdata", "isd_history.rda", package = "GSODR"))

stations_df <- isd_history %>%
  clean_names() %>%
  filter(country_name == "AUSTRALIA") %>%
  mutate(begin_year = as.integer(str_sub(begin, 1, 4)),
         end_year   = as.integer(str_sub(end, 1, 4))) %>%
  filter(begin_year <= 1970,
         end_year >= 2025) %>%
  select(stnid, name, begin_year, end_year) %>%
  arrange(begin_year)

stations_df

# Scan the name column for a city you want, and note its
# stnid.


# --- Download your city -----------------------------------
# stnid goes into get_GSOD().
#
# Sydney Airport is filled in as an EXAMPLE. Replace the
# stnid with your own.
#
# Start at 1973 or later, even if begin_year is earlier.
# NOAA is missing 1965-1972 for almost every station, and
# if even ONE year you ask for is missing, get_GSOD()
# stops with "The file downloads have failed".
#
# get_GSOD() hands back the SAME columns as Duluth - year,
# month, temp, already lower case from clean_names(). There
# is nothing to rename, so every line of the homework is
# code you have already run, with city_df in place of
# dlh_df.
#
# Still failing? Your station is missing a year. Go back to
# stations_df and pick another station in the same country -
# a capital city or a major airport is safest.

city_df <- get_GSOD(years = 1973:2025,
                    station = "947670-99999") %>%
  clean_names()

# Did it work?
dim(city_df)

# TODO: put YOUR station in and run it again before you
#       leave class. You need it for the homework.

# THINK: which city did you pick? Northern or southern
# hemisphere - will you need to swap the season labels?


# --- Another source worth knowing: NASA POWER -------------
# You are NOT using this for the homework, but a station is
# not the only way to get climate data.
#
# nasapower needs no station at all - just a longitude and
# a latitude - and gives you 1981 to now for anywhere on
# Earth with NO gaps.
#
# Note the order: lonlat = c(LONGITUDE, LATITUDE)
#   SOUTH of the equator -> NEGATIVE latitude
#   WEST of Greenwich    -> NEGATIVE longitude
#
# Its columns come back as MM and T2M, so rename() IS
# needed here - the small translation every new source
# needs. Run it once, with London, just to see it work.

power_df <- get_power(community = "ag",
                      lonlat = c(-0.13, 51.51),
                      pars = "T2M",
                      dates = c("1981-01-01", "2024-12-31"),
                      temporal_api = "daily") %>%
  clean_names() %>%
  rename(month = mm, temp = t2m)

dim(power_df)

# GSOD station : country + stnid, 1930s-2025, WITH gaps,
#                columns already named year/month/temp
# NASA POWER   : longitude + latitude, 1981-now, no gaps,
#                a modelled ~50 km grid cell, needs rename()
#
# Use GSOD for the homework. The longer record is the point,
# and it lets you compare against the Duluth record.

invisible(NULL)


# ==========================================================
# End of the in-class part. Now open 12_weather_homework.R -
# that is the file you turn in.
# ==========================================================
