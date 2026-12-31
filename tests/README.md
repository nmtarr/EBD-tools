# Interactive function checks

This directory contains one readable Jupyter notebook per top-level function
in `resources/ebd_tools.R`. The notebooks use small synthetic observation,
checklist, prediction, and block-boundary data, so they can be run without
access to a personal EBD download. Shared inputs are defined in
`notebook_fixtures.R`.

Open a notebook with the **R (ebd-tools)** kernel and choose **Run All**. The
repository's [environment setup](../README.md#getting-started) describes how
to create that kernel. To execute all notebooks in batch from the repository
root, run:

```sh
jupyter nbconvert --to notebook --execute \
  --output-dir /tmp/ebd-tools-notebook-results tests/*.ipynb
```

Each notebook prints the result and includes a small assertion for its main
behavior. Map and plot examples return objects for interactive inspection;
`visit_checklist()` replaces the browser opener in its example to avoid
launching an external page.
