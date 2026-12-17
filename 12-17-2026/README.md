# Pathview comparisons and peak RAM — December 17, 2026

This folder collects the R Pathview, R SBGNview, and Pathview Plus comparison,
including the peak memory runs, original logs, graphs, pathway pictures,
notebook, scripts, and detailed outputs.

## Peak memory

Median peak memory across three full-script runs:

| Runner | Median peak RSS |
|---|---:|
| R Pathview 1.52.0 | **913.8 MiB** |
| Pathview Plus 3.1.0 | **1,343.6 MiB** |
| R SBGNview 1.26.0 | **1,696.2 MiB** |

![Peak RAM chart](figures/peak-rss-comparison.png)

These are full-run peaks measured with macOS `/usr/bin/time -l`. Each runner
includes startup, package loading, its checks and image writing; their workloads
differ. See the [full RAM comparison](reports/PEAK-RAM-COMPARISON.md) for the
scope and all run values.

## Pathway pictures

R Pathview and Pathview Plus rendering the same KEGG pathway:

![KEGG pathway side-by-side](figures/pathview-kegg-side-by-side.png)

R SBGNview and Pathview Plus rendering the same SBGN map:

![SBGN pathway side-by-side](figures/sbgnview-pathview-plus-side-by-side.png)

The [curated figures](outputs-that-matter/01-key-figures/) contain the other
pathway pictures, close-ups, SVG and PDF examples. The [complete results](results/)
include the original rendered outputs, tables, JSON, and check evidence.

## Folder guide

- `data/` — shared inputs and per-run memory measurements.
- `figures/` — memory/runtime charts, comparison panels, and original pathway
  images.
- `logs/` — all nine raw `/usr/bin/time -l` outputs.
- `notebooks/` — source and executed comparison notebook plus execution proof.
- `outputs-that-matter/` — a curated, easier-to-browse set of figures, tables,
  and reports.
- `reports/` — this date's memory summary and the detailed comparison notes.
- `results/` — complete output files from the comparison runs.
- `scripts/` — the comparison runners and `make_memory_charts.R`.
- `sources/pathview-plus/` — Pathview Plus source pinned to commit
  `d4d45decec56e1ebec15cf04ae62ff944851780e`.

## Rebuild the charts

The memory and runtime plots are ordinary base-R charts made directly from the
CSV. The chart script uses no AI image generation and needs no extra R packages.
From the repository root, run:

```bash
Rscript 12-17-2026/scripts/make_memory_charts.R
```

The pathway panels use the original PNG outputs from the comparison runs.
