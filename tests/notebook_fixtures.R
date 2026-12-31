notebook_test_data <- function() {
  observations <- data.frame(
    common_name = c(
      "Wood Thrush", "Wood Thrush", "Wood Thrush", "Wood Thrush",
      "American Robin", "American Robin"
    ),
    scientific_name = c(
      "Hylocichla mustelina", "Hylocichla mustelina",
      "Hylocichla mustelina", "Hylocichla mustelina",
      "Turdus migratorius", "Turdus migratorius"
    ),
    atlas_block = c("A", "A", "B", "C", "B", "C"),
    observation_date = c(
      "2024-05-10", "2024-05-20", "2024-06-02", "2024-05-25",
      "2024-04-15", "2024-08-04"
    ),
    breeding_category = c("C3", "C4", "C2", "C1", "", ""),
    breeding_code = c("S7", "PE", "H", "F", "H", ""),
    behavior_code = c("S7", "PE", "H", "F", "H", ""),
    state = "North Carolina",
    county = c("Wake", "Wake", "Durham", "Buncombe", "Durham", "Buncombe"),
    observer_id = c("observer-1", "observer-1", "observer-1", "observer-2",
                    "observer-2", "observer-2"),
    project_identifiers = c("P1|P2", "P1", "P1", "P2", "P2", ""),
    group_identifier = "",
    longitude = c(-78.6, -78.7, -78.9, -82.5, -78.8, -82.4),
    latitude = c(35.8, 35.9, 36.0, 35.6, 36.0, 35.7),
    sampling_event_identifier = c(
      "S100", "S101", "S102", "S103", "S104", "S105"
    ),
    observation_count = "1",
    protocol_type = c(
      "Traveling", "Stationary", "Traveling", "Stationary",
      "Traveling", "Stationary"
    ),
    duration_minutes = c(45, 30, 60, 25, 40, 35),
    effort_distance_km = c(1.2, 0, 2.0, 0, 1.0, 0),
    number_observers = 1L,
    all_species_reported = c(TRUE, TRUE, FALSE, TRUE, FALSE, TRUE),
    locality_type = c(
      "P", "H", "P", "H", "P", "H"
    ),
    time_observations_started = c(
      "07:00:00", "08:00:00", "06:30:00", "09:00:00",
      "07:30:00", "08:30:00"
    ),
    year = 2024L,
    stringsAsFactors = FALSE
  )

  sampling <- data.frame(
    sampling_event_identifier = paste0("S", 100:105),
    atlas_block = c("A", "A", "B", "C", "B", "C"),
    observation_date = observations$observation_date,
    observer_id = observations$observer_id,
    state = observations$state,
    county = observations$county,
    longitude = observations$longitude,
    latitude = observations$latitude,
    protocol_type = observations$protocol_type,
    duration_minutes = observations$duration_minutes,
    effort_distance_km = observations$effort_distance_km,
    number_observers = observations$number_observers,
    all_species_reported = observations$all_species_reported,
    locality_type = observations$locality_type,
    time_observations_started = observations$time_observations_started,
    year = observations$year,
    project_identifiers = observations$project_identifiers,
    group_identifier = "",
    stringsAsFactors = FALSE
  )

  square <- function(xmin, ymin, xmax, ymax) {
    sf::st_polygon(list(rbind(
      c(xmin, ymin), c(xmax, ymin), c(xmax, ymax),
      c(xmin, ymax), c(xmin, ymin)
    )))
  }
  blocks <- sf::st_sf(
    atlas_block = c("A", "B", "C"),
    priority = c(1, 0, 1),
    ecoregion = c("Coastal Plain", "Piedmont", "Mountains"),
    county = c("Wake", "Durham", "Buncombe"),
    id_web_blockmap = c("A", "B", "C"),
    geometry = sf::st_sfc(
      square(-79.0, 35.5, -78.5, 36.0),
      square(-79.2, 35.8, -78.7, 36.3),
      square(-82.7, 35.4, -82.2, 35.9),
      crs = 4326
    )
  )

  predictions <- data.frame(
    atlas_block = c("A", "B", "C", "A", "B", "C"),
    species = "Wood Thrush",
    source = "eBird",
    season = "breeding",
    present = TRUE,
    stringsAsFactors = FALSE
  )
  breeding_dates <- data.frame(
    species = "Wood Thrush",
    start_date = "05-01",
    end_date = "06-01",
    stringsAsFactors = FALSE
  )

  list(
    observations = observations,
    sampling = sampling,
    blocks = blocks,
    predictions = predictions,
    breeding_dates = breeding_dates
  )
}
