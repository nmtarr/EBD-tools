# R Package Management Review

This document records the package review and the verified Conda setup for using
EBD-tools in Jupyter Notebook, R Markdown, Quarto, and the R CLI. The versions
in the findings table are from the standalone R installation before the Conda
environment was set up; the validation section records the current environment.

## Findings

The main modernization need is `tmap`, not a wholesale replacement of `sf`.

| Area | Initial standalone R environment | Current Conda status / remaining work |
|---|---|---|
| R runtime | R 4.3.1; the shell resolved `R` to `/usr/local/bin/R` and `/Library/Frameworks/R.framework`, not Conda R | The Conda environment now uses R 4.5.3. Use the `R (ebd-tools)` Jupyter kernel or activate the environment for CLI and rendering. |
| Spatial vectors | `sf` 1.0.20 | The environment now uses `sf` 1.1.3. Keep `sf`; it remains the appropriate vector-data library and uses GDAL, GEOS, PROJ, and `s2`. [sf on CRAN](https://cran.r-project.org/package=sf) · [r-sf on Conda-forge](https://anaconda.org/conda-forge/r-sf) |
| Thematic maps | `tmap` 3.3.3 | The environment now uses tmap 4.4.1. Review and test existing map code for v4 API differences, particularly dot-layer visual variables and older popup arguments. [tmap news](https://cran.r-project.org/web/packages/tmap/news/news.html) · [current tmap symbols reference](https://r-tmap.github.io/tmap/reference/tm_symbols.html) |
| Retired spatial libraries | No direct `rgdal`, `rgeos`, or `maptools` calls found | No replacements are needed for packages the code does not call. The `sp` startup notice comes from the dependency stack; it does not mean EBD-tools directly uses those retired packages. [R-spatial migration notes](https://r-spatial.org/r/2023/05/15/evolution4.html) |
| EBD reading | `auk` 0.8.2 | `auk` 0.10.0 is installed from CRAN in the Conda environment because `r-auk` is unavailable on Conda-forge. Reinstall it after creating a fresh environment. [auk on CRAN](https://cran.r-project.org/package=auk) |
| Interactive plots | `ggiraph` 0.8.13 with `ggplot2` 3.5.2 | The environment now has `ggiraph` 0.9.9 and `ggplot2` 4.0.5. Keep them updated together. [ggiraph](https://cran.r-project.org/package=ggiraph) · [ggplot2](https://cran.r-project.org/package=ggplot2) |
| Reports and notebooks | `rmarkdown` 2.23, `knitr` 1.43, `IRkernel` 1.3.2 | The environment uses `rmarkdown` 2.33, `knitr` 1.53, and `IRkernel` 1.3.2. The dedicated **R (ebd-tools)** kernel is registered. [IRkernel setup](https://github.com/IRkernel/IRkernel#installation) · [Quarto with R](https://quarto.org/docs/computations/r.html) |
| Other packages | `maps` 3.4.1, `hms` 1.1.3, `gridBase` 0.4.7, `RColorBrewer` 1.1.3 | The environment uses `maps` 3.4.4 and `hms` 1.1.4. `RColorBrewer` and `gridBase` remain available; consider removing `gridBase` if the base/grid plot bridge in `breeding_boxplot()` is rewritten in ggplot. |
| Optional scripts | `ebirdst` appears in a single-use script | Keep it out of the core environment unless you still use that script. |

The README now directs users to the Conda environment instead of a manual
package-install list. The main function file,
[resources/ebd_tools.R](resources/ebd_tools.R), still attaches `tidyverse`,
`sf`, and `tmap` when sourced. In the future, consider making `source()` avoid
attaching packages and deferring optional mapping/plot dependencies until those
functions are called.

## Recommended package management

Use **Conda-forge as the primary manager** for R, Jupyter, Quarto, and the
compiled spatial stack. Put the requirements in `environment.yml`, use only
the `conda-forge` channel with strict priority, and generate platform-specific
locks with `conda-lock`. This keeps GDAL/GEOS/PROJ and the R packages built
against them together.

- [Conda environment management](https://docs.conda.io/projects/conda/en/latest/user-guide/tasks/manage-environments.html)
- [Conda-forge channel guidance](https://conda-forge.org/docs/user/tipsandtricks/)
- [conda-lock](https://conda.github.io/conda-lock/)

The repository's [environment.yml](../environment.yml) defines a starting
environment. It uses only Conda-forge (with `nodefaults`) to avoid mixing
channels for compiled spatial dependencies, and includes Pandoc for
R Markdown rendering.

`auk` is not available on Conda-forge, so install it from CRAN into the
environment's R library:

```sh
conda run -n ebd-tools Rscript -e 'install.packages("auk", lib = .Library, repos = "https://cloud.r-project.org")'
```

Avoid installing alternate copies of Conda-managed spatial packages from CRAN
into the same environment. For fully locked, multi-platform recreations, an
environment file plus `conda-lock` is preferable to maintaining competing
Conda and `renv` lockfiles.

The same [EBD-tools R source](resources/ebd_tools.R) can serve all four
interfaces: `source()` it in an R notebook, an R Markdown/Quarto document, or
an R script. Register the Jupyter kernel with:

```sh
conda run -n ebd-tools Rscript -e 'IRkernel::installspec(user = TRUE, name = "ebd-tools", displayname = "R (ebd-tools)")'
```

Launch Jupyter and render documents from the activated environment. Select the
**R (ebd-tools)** kernel for notebooks.

## Environment validation

On macOS arm64, the current environment uses R 4.5.3 from
`/opt/miniconda3/envs/ebd-tools`. The verified package versions include `sf`
1.1.3, `tmap` 4.4.1, `auk` 0.10.0, `ggplot2` 4.0.5, `ggiraph` 0.9.9,
`rmarkdown` 2.33, and `knitr` 1.53. JupyterLab 4.7.0, Quarto 1.11.10, and
Pandoc 3.10 are also available from the environment.

The core R source loaded successfully, `tests/test_local_inputs.R` passed,
and the R Markdown Pandoc check succeeded. Startup emitted non-fatal notices
that the recommended `codetools` package is not installed.
