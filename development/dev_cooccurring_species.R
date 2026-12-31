# Summarize other species reported on checklists containing a target species.

source("resources/ebd_tools.R")
observations <- get_observations(
  observations = "data/ebd.csv",
  state = "North Carolina",
  start_date = "2023-04-01",
  end_date = "2023-05-31"
) |> to_EBD_format()

target_species <- "Black-throated Green Warbler"
target_checklists <- unique(
  observations$sampling_event_identifier[
    observations$common_name == target_species
  ]
)
cooccurring <- observations[
  observations$sampling_event_identifier %in% target_checklists, , drop = FALSE
]
counts <- sort(table(cooccurring$common_name), decreasing = TRUE)
print(counts)
