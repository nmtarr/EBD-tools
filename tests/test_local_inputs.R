source("resources/ebd_tools.R")

ebd_fixture <- system.file("extdata", "ebd-sample.txt", package = "auk")
sampling_fixture <- system.file(
  "extdata", "zerofill-ex_sampling.txt", package = "auk"
)
stopifnot(nrow(get_observations(ebd_fixture)) > 0L)
stopifnot(nrow(get_checklists(sampling_fixture)) > 0L)

observations <- data.frame(
  common_name = c("Wood Thrush", "Wood Thrush"),
  atlas_block = c("A", "B"),
  observation_date = c("2024-05-10", "2024-06-02"),
  breeding_category = c("C3", ""),
  state = "North Carolina",
  stringsAsFactors = FALSE
)

filtered <- get_observations(
  observations,
  species = "Wood Thrush",
  start_date = "2024-01-01",
  end_date = "2024-12-31"
)
stopifnot(nrow(filtered) == 2L)
stopifnot(inherits(
  try(get_observations(observations, start_date = c("2024-01-01", "2024-02-01")),
      silent = TRUE),
  "try-error"
))

blocks <- sf::st_sf(
  atlas_block = c("A", "B"),
  priority = c(1, 0),
  geometry = sf::st_sfc(
    sf::st_polygon(list(rbind(c(-80, 35), c(-79, 35), c(-79, 36),
                              c(-80, 36), c(-80, 35)))),
    sf::st_polygon(list(rbind(c(-79, 35), c(-78, 35), c(-78, 36),
                              c(-79, 36), c(-79, 35)))),
    crs = 4326
  )
)
stopifnot(nrow(get_blocks(blocks, spatial = TRUE)) == 2L)
stopifnot(nrow(get_blocks(blocks, priority_only = TRUE)) == 1L)

predictions <- data.frame(
  atlas_block = c("A", "B"),
  species = "Wood Thrush",
  source = "eBird",
  season = "breeding",
  present = c(TRUE, TRUE)
)
breeding_dates <- data.frame(
  species = "Wood Thrush",
  start_date = "05-01",
  end_date = "06-01"
)
needed <- blocks_needed(
  "Wood Thrush", "eBird", "breeding", observations, blocks, predictions,
  breeding_dates
)
stopifnot(identical(needed$atlas_block, "B"))
predictions$present[[2]] <- FALSE
stopifnot(nrow(get_predicted_presence(
  "Wood Thrush", "eBird", "summer", predictions
)) == 1L)
stopifnot(identical(
  get_breeding_dates(
    "Wood Thrush",
    data.frame(Species = "Wood Thrush", Start_Date = "05-01",
               End_Date = "06-01")
  ),
  c("05-01", "06-01")
))
stopifnot(inherits(
  map_needed_highest("Wood Thrush", observations, blocks, predictions,
                     breeding_dates),
  "ggplot"
))
