# Example: summarize one species in a locally supplied atlas block.

source("resources/ebd_tools.R")

species <- "American Robin"
block <- "YOUR_ATLAS_BLOCK"
ebd_file <- "data/ebd.csv"

records <- get_observations(
  observations = ebd_file,
  species = species,
  state = "North Carolina"
)
block_summary <- block_spp_lists(
  block = block,
  observations = records,
  start_day = 1,
  end_day = 365
)
print(block_summary)
