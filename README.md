# EBD-tools

EBD-tools provides R functions for exploring and summarizing eBird Basic
Dataset (EBD) downloads. It is intended for birders who want to analyze their
own data.

## Getting started

### Create the Conda environment

From the repository root, create the environment:

```sh
conda env create -f environment.yml
conda activate ebd-tools
```

If the environment already exists, update it instead:

```sh
conda env update -n ebd-tools -f environment.yml
conda activate ebd-tools
```

`auk` is not available on Conda-forge, so install it from CRAN into the
environment's R library:

```sh
conda run -n ebd-tools Rscript -e 'install.packages("auk", lib = .Library, repos = "https://cloud.r-project.org")'
```

To use this R environment in Jupyter, register its kernel once:

```sh
conda run -n ebd-tools Rscript -e 'IRkernel::installspec(user = TRUE, name = "ebd-tools", displayname = "R (ebd-tools)")'
```

Then launch Jupyter from the activated environment and select **R (ebd-tools)**:

```sh
conda activate ebd-tools
jupyter lab
```

The same environment can be used for R scripts, R Markdown, and Quarto. For
example, run `Rscript` or `quarto render path/to/document.qmd` after activating
it.

Check that `auk` is available in this environment with:

```sh
conda run -n ebd-tools Rscript -e 'cat(find.package("auk"), "\n"); print(packageVersion("auk"))'
```

### Load the functions

From the repository root, load the functions:

```r
source("resources/ebd_tools.R")
```

The script does not install packages, read configuration files, or connect to a
database. EBD reader functions accept either a local file path or a data frame.
File inputs are read into memory, so make sure your computer has enough memory
for the size of your EBD download.

See [the setup example](resources/setup_code_example.Rmd) for reading EBD
observations and sampling-event data.

## Local reference data

Some atlas and block-level functions also need reference data supplied by the
user:

- Block boundaries as an `sf` object, with an `atlas_block` identifier. Some
  common block-code column names can be normalized automatically.
- Breeding dates as a data frame with `species`, `start_date`, and `end_date`
  columns. Dates can use `MM-DD` or full `YYYY-MM-DD` format.
- Predictions as a data frame with `atlas_block`, `species` (or `common_name`),
  `source`, and `season` columns. An optional `present` column indicates
  predicted presence.

These inputs may be limited to a user's chosen geographic and time extent.
Functions requiring these inputs report an error when the required data is not
provided; they do not fetch reference data automatically.

## Core functions

| Function | Purpose |
| --- | --- |
| `get_observations()` | Read and filter local EBD observation records. |
| `get_checklists()` | Read and filter local sampling-event records. |
| `get_breeding_records()` | Filter observations to breeding or behavior codes. |
| `get_blocks()` | Normalize user-supplied block boundaries and identifiers. |
| `get_breeding_dates()` | Select a species' dates from a local breeding-date table. |
| `block_spp_lists()` | Summarize species and breeding categories for a block. |
| `highest_category()` | Map the highest reported breeding category by block. |
| `blocks_needed()` | Find predicted blocks without an observation in the selected season. |
| `map_needed_highest()` | Map needed blocks alongside reported breeding categories. |
| `calculate_breeding_dates()` | Estimate breeding dates from local observations and blocks. |

Use `?function_name` for help after sourcing the script. The `development/`
directory contains focused local-input examples; replace the sample paths and
reference data with your own files.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for contribution guidelines and
[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) for the code of conduct.
