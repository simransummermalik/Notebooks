# Peak memory and pathway comparison

**Run date:** December 17, 2026  
**Measurement:** macOS `/usr/bin/time -l`, three fresh-process runs per comparison runner

The peak-memory and elapsed-time charts are standard base-R plots built from
the run-level CSV, with each run shown as a point and the median marked by a
thick line. They are not AI-generated images. Run
`Rscript scripts/make_memory_charts.R` to rebuild them.

## Results

| Comparison runner | Version | Run 1 | Run 2 | Run 3 | Median peak RSS |
|---|---:|---:|---:|---:|---:|
| R Pathview | 1.52.0 | 912.9 MiB | 914.5 MiB | 913.8 MiB | **913.8 MiB** |
| Pathview Plus | 3.1.0 | 1,283.4 MiB | 1,377.9 MiB | 1,343.6 MiB | **1,343.6 MiB** |
| R SBGNview | 1.26.0 | 1,720.4 MiB | 1,696.2 MiB | 1,663.0 MiB | **1,696.2 MiB** |

![Peak resident memory by runner](../figures/peak-rss-comparison.png)

Elapsed time is included as context. It is also the time for the whole runner,
not one package call.

![Wall time by runner](../figures/runtime-comparison.png)

The measurement captures the maximum resident set size of each complete
comparison script, including R or Python startup, dependency loading, input
handling, checks, and image/table output. The runners exercise different
scenarios, so the RAM numbers are **whole-workflow peaks**, not an isolated,
apples-to-apples measurement of package-only memory. Raw byte counts,
converted MiB values, elapsed times, and check outcomes are in
[`data/peak-rss-runs.csv`](../data/peak-rss-runs.csv). Original `time -l`
outputs are in [`logs/`](../logs/).

## What was compared

- R Pathview 1.52.0 against Pathview Plus 3.1.0 on shared KEGG pathway data.
- R SBGNview 1.26.0 against Pathview Plus 3.1.0 on the same SBGN map and
  two-condition data.
- Pathview Plus was pinned to commit
  `d4d45decec56e1ebec15cf04ae62ff944851780e`.
- The R environment was R 4.6.1 with Bioconductor 3.23.

The Python comparison passed all 16 comparison checks. SBGNview passed its
comparison. R Pathview completed with 10 checks passed and one known visual
difference: the C00022 compound circle measured 8 pixels in the R output and
4 pixels in the Python output.

## Pathway images

The shared KEGG pathway render is shown below. This comparison was about
90.16% identical by pixel, with an average channel difference of 1.39/255.

![R Pathview and Pathview Plus on the same KEGG pathway](../figures/pathview-kegg-side-by-side.png)

The SBGN render pair uses the same P00001 pathway and condition data.

![R SBGNview and Pathview Plus on the same SBGN pathway](../figures/sbgnview-pathview-plus-side-by-side.png)

The gene-and-compound image comparison is also included:

![R Pathview and Pathview Plus gene and compound mapping](../figures/pathview-gene-compound-side-by-side.png)

## Files

- `../data/peak-rss-runs.csv` — run-level measurements and check outcomes.
- `../logs/` — the nine unedited macOS timing logs.
- `../results/` — full comparison results: figures, tables, JSON summaries,
  and check evidence.
- `../outputs-that-matter/` — curated figures, tables, notebook, and reports.
- `../scripts/` — comparison runners and the figure-generation script.
- `../sources/pathview-plus/` — source checkout at the pinned commit.
