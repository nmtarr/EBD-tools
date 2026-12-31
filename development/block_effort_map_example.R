# Summarize local checklist effort by atlas block.

source("resources/ebd_tools.R")

checklists <- get_checklists(
  sampling = "data/sampling-events.csv",
  state = "North Carolina"
) |> to_EBD_format()
blocks <- get_blocks(sf::st_read("data/blocks.gpkg"), spatial = TRUE)

checklist_counts <- checklists |>
  dplyr::filter(!is.na(atlas_block)) |>
  dplyr::distinct(atlas_block, sampling_event_identifier) |>
  dplyr::count(atlas_block, name = "checklists")

block_effort <- dplyr::left_join(blocks, checklist_counts, by = "atlas_block")
block_effort$checklists[is.na(block_effort$checklists)] <- 0

ggplot(block_effort) +
  geom_sf(aes(fill = checklists), color = "white", linewidth = 0.1) +
  scale_fill_viridis_c() +
  theme_minimal()
