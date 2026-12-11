install.packages(c(
  "robis",
  "dplyr",
  "ggplot2",
  "readr",
  "lubridate",
  "sf"
))

library(robis)
library(dplyr)
library(readr)
library(sf)

# Approximate GBR search region
gbr_bbox <- "POLYGON((
  142 -25,
  154 -25,
  154 -10,
  142 -10,
  142 -25
))"

# Download green turtle occurrence records
turtles_raw <- occurrence(
  scientificname = "Chelonia mydas",
  geometry = gbr_bbox
)

# Check number of records
nrow(turtles_raw)

# Inspect dataset
names(turtles_raw)
head(turtles_raw)

# Save original dataset
write_csv(turtles_raw, "turtles_raw.csv")

# Missing values in important columns
colSums(is.na(
  turtles_raw[, c(
    "decimalLatitude",
    "decimalLongitude",
    "eventDate"
  )]
))

# Species represented
table(turtles_raw$scientificName)

# Date coverage
summary(turtles_raw$eventDate)

# Source datasets
if ("datasetName" %in% names(turtles_raw)) {
  print(sort(table(turtles_raw$datasetName),
             decreasing = TRUE))
}

library(dplyr)

# Check missing values
colSums(is.na(turtles_raw[, c(
  "decimalLatitude",
  "decimalLongitude",
  "eventDate",
  "scientificName"
)]))

# Check species represented
table(turtles_raw$scientificName,
      useNA = "ifany")
# Check observation years
table(turtles_raw$year,
      useNA = "ifany")
# Examine the largest contributing datasets
turtles_raw %>%
  count(datasetName, sort = TRUE) %>%
  print(n = 15)# Examine the largest contributing datasets
turtles_raw %>%
  count(datasetName, sort = TRUE) %>%
  print(n = 15)

library(dplyr)
library(lubridate)

# Inspect actual date formats
head(turtles_raw$eventDate, 20)

# Convert dates and extract years
turtles_dates <- turtles_raw %>%
  mutate(
    observation_date = as.Date(
      substr(eventDate, 1, 10)
    ),
    observation_year = year(observation_date)
  )

# Check newly extracted years
table(turtles_dates$observation_year,
      useNA = "ifany")

# Check date coverage
range(turtles_dates$observation_date,
      na.rm = TRUE)

# Check missing converted dates
sum(is.na(turtles_dates$observation_date))

library(dplyr)

# Source datasets contributing the most records
turtles_dates %>%
  count(datasetName, sort = TRUE) %>%
  print(n = 15)

# Record types
turtles_dates %>%
  count(basisOfRecord, sort = TRUE)

# Record types in 2013 and 2014
turtles_dates %>%
  filter(observation_year %in% c(2013, 2014)) %>%
  count(basisOfRecord, sort = TRUE)

# Check identifiers available
names(turtles_dates)[
  grepl("ID|id|dataset|collection",
        names(turtles_dates))
]


library(dplyr)

# Check duplicated occurrence identifiers
turtles_human %>%
  filter(!is.na(occurrenceID)) %>%
  summarise(
    total_ids = n(),
    unique_ids = n_distinct(occurrenceID),
    repeated_ids = n() - n_distinct(occurrenceID)
  )

# Check repeated coordinates on the same date
turtles_human %>%
  count(
    decimalLatitude,
    decimalLongitude,
    observation_date,
    sort = TRUE
  ) %>%
  filter(n > 1) %>%
  print(n = 15)

# Inspect records without dataset names
turtles_human %>%
  filter(is.na(datasetName)) %>%
  count(collectionCode, basisOfRecord, sort = TRUE)
library(dplyr)

# Select human observations with valid dates and coordinates
turtles_human <- turtles_dates %>%
  filter(
    basisOfRecord == "HumanObservation",
    !is.na(observation_date),
    !is.na(decimalLatitude),
    !is.na(decimalLongitude),
    decimalLatitude >= -25,
    decimalLatitude <= -10,
    decimalLongitude >= 142,
    decimalLongitude <= 154,
    observation_year >= 2003,
    observation_year <= 2025
  )

# Check number of remaining records
nrow(turtles_human)

# Check observation years
table(turtles_human$observation_year)

# Check contributing datasets
turtles_human %>%
  count(datasetName, sort = TRUE) %>%
  print(n = 15)






# Select important columns
turtles_export <- turtles_clean %>%
  transmute(
    occurrenceID,
    latitude = decimalLatitude,
    longitude = decimalLongitude,
    observation_date = as.character(observation_date),
    observation_year,
    scientificName,
    datasetName,
    collectionCode,
    coordinateUncertaintyInMeters
  )

# Save CSV
write.csv(
  turtles_export,
  "green_turtle_occurrences_GBR_candidate.csv",
  row.names = FALSE
)

# Verify export
nrow(turtles_export)
head(turtles_export)



library(dplyr)

# Remove duplicate occurrence IDs
turtles_clean <- turtles_human %>%
  distinct(occurrenceID, .keep_all = TRUE)

# Check number of records
nrow(turtles_clean)

# Verify IDs are unique
n_distinct(turtles_clean$occurrenceID)







library(ggplot2)

ggplot(turtles_export,
       aes(x = longitude, y = latitude)) +
  geom_point(
    color = "darkgreen",
    alpha = 0.4,
    size = 1
  ) +
  coord_quickmap() +
  labs(
    title = "Green Turtle Occurrence Records",
    subtitle = "Northeastern Australia, 2004–2025",
    x = "Longitude",
    y = "Latitude"
  ) +
  theme_minimal()





library(dplyr)

# Check final dataset
nrow(turtles_clean)

# Check repeated occurrence identifiers
turtles_clean %>%
  count(occurrenceID, sort = TRUE) %>%
  filter(n > 1) %>%
  print(n = 20)

# Check missing coordinates
sum(is.na(turtles_clean$decimalLatitude))
sum(is.na(turtles_clean$decimalLongitude))

# Check observation years
range(turtles_clean$observation_year, na.rm = TRUE)




# Check missing occurrence identifiers
sum(is.na(turtles_clean$occurrenceID) |
      trimws(turtles_clean$occurrenceID) == "",
    na.rm = TRUE)

# Check whether multiple observations share locations
turtles_clean %>%
  count(decimalLatitude, decimalLongitude,
        sort = TRUE) %>%
  filter(n > 1) %>%
  summarise(
    repeated_locations = n(),
    records_at_repeated_locations = sum(n),
    maximum_records_at_one_location = max(n)
  )




# Check repeated locations on the same observation date

turtles_clean %>%
  count(
    decimalLatitude,
    decimalLongitude,
    observation_date,
    sort = TRUE
  ) %>%
  filter(n > 1) %>%
  summarise(
    repeated_location_dates = n(),
    records_in_repeated_groups = sum(n),
    maximum_records_per_group = max(n)
  )






# Inspect records sharing coordinates and dates

turtles_clean %>%
  group_by(
    decimalLatitude,
    decimalLongitude,
    observation_date
  ) %>%
  filter(n() > 1) %>%
  ungroup() %>%
  select(
    occurrenceID,
    scientificName,
    observation_date,
    decimalLatitude,
    decimalLongitude,
    datasetName,
    basisOfRecord
  ) %>%
  arrange(
    observation_date,
    decimalLatitude,
    decimalLongitude
  ) %>%
  print(n = 20)






library(dplyr)

# Identify records sharing location and date
repeated_records <- turtles_clean %>%
  group_by(
    decimalLatitude,
    decimalLongitude,
    observation_date
  ) %>%
  filter(n() > 1) %>%
  ungroup()

# Summarise repeated records by dataset
repeated_records %>%
  mutate(
    source = if_else(
      is.na(datasetName),
      "Missing dataset name",
      datasetName
    )
  ) %>%
  count(source, sort = TRUE) %>%
  print(n = 20)

# Identify records with release identifiers
turtles_clean %>%
  filter(
    grepl(
      "release",
      occurrenceID,
      ignore.case = TRUE
    )
  ) %>%
  count(datasetName, sort = TRUE)







# Investigate records identified as releases

release_records <- turtles_clean %>%
  filter(
    grepl("release", occurrenceID,
          ignore.case = TRUE)
  )

# Check number of records
nrow(release_records)

# Inspect metadata
release_records %>%
  select(
    occurrenceID,
    scientificName,
    observation_date,
    decimalLatitude,
    decimalLongitude,
    basisOfRecord,
    datasetName,
    institutionCode,
    collectionCode,
    occurrenceRemarks
  ) %>%
  print(n = 15, width = Inf)






library(dplyr)

# Create analysis dataset excluding confirmed release events
turtles_analysis <- turtles_clean %>%
  filter(
    !(
      grepl("release", occurrenceID, ignore.case = TRUE) &
        !is.na(occurrenceRemarks) &
        grepl("Release of animal",
              occurrenceRemarks,
              ignore.case = TRUE)
    )
  )

# Compare record counts
cat("Original cleaned records:", nrow(turtles_clean), "\n")
cat("Records retained:", nrow(turtles_analysis), "\n")
cat("Records excluded:",
    nrow(turtles_clean) - nrow(turtles_analysis), "\n")

# Check for remaining release records
turtles_analysis %>%
  filter(grepl("release", occurrenceID,
               ignore.case = TRUE)) %>%
  count(occurrenceRemarks, sort = TRUE)






# Export final analysis dataset for Google Earth Engine

library(dplyr)
library(readr)

turtles_gee <- turtles_analysis %>%
  transmute(
    occurrenceID,
    scientificName,
    observation_date,
    observation_year,
    latitude = decimalLatitude,
    longitude = decimalLongitude
  )

# Export CSV
write_csv(
  turtles_gee,
  "green_turtle_occurrences_GBR_final.csv"
)

# Verify exported dataset
nrow(turtles_gee)
head(turtles_gee)