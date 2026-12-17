#!/usr/bin/env Rscript

# Create ordinary, data-driven charts from the recorded memory-run CSV.
# Uses only base R graphics; no AI image generation or plot packages.

script_arg <- grep("^--file=", commandArgs(trailingOnly = FALSE), value = TRUE)
if (length(script_arg) != 1L) stop("Run this file with Rscript")
script_file <- normalizePath(sub("^--file=", "", script_arg[[1]]), mustWork = TRUE)
root <- normalizePath(file.path(dirname(script_file), ".."), mustWork = TRUE)
data <- read.csv(file.path(root, "data", "peak-rss-runs.csv"), stringsAsFactors = FALSE)
figures <- file.path(root, "figures")
dir.create(figures, recursive = TRUE, showWarnings = FALSE)

runner_order <- c("R Pathview", "Pathview Plus", "R SBGNview")
runner_labels <- c("R\nPathview", "Pathview\nPlus", "R\nSBGNview")
runner_colors <- c("#2878B5", "#E07A28", "#718A3A")
note <- paste(
  "Dots show the three fresh-process runs; thick marks show medians.",
  "Each point is a complete comparison runner, including startup, package loading,",
  "checks and output writing. Runner workloads differ."
)
note_lines <- strwrap(note, width = 132)

draw_chart <- function(metric, title, y_label, unit, y_limits, ticks, output_stem) {
  plot_one <- function() {
    par(mar = c(8.1, 5.6, 4.3, 1.2), xaxs = "i", yaxs = "i",
        col.axis = "#455A64", col.lab = "#263238", family = "sans")
    plot(
      NA, xlim = c(0.55, 3.45), ylim = y_limits,
      xaxt = "n", yaxt = "n", xlab = "", ylab = y_label,
      bty = "n", main = "", frame.plot = FALSE
    )
    abline(h = ticks, col = "#DCE3E8", lwd = 1)
    axis(2, at = ticks, las = 1, lwd = 0, lwd.ticks = 0,
         col.axis = "#455A64", cex.axis = 0.95)
    axis(1, at = seq_along(runner_order), labels = runner_labels,
         tick = FALSE, line = 0, cex.axis = 1.05, col.axis = "#263238")
    title(main = title, adj = 0, line = 1.3, cex.main = 1.5, font.main = 2,
          col.main = "#17252E")

    for (i in seq_along(runner_order)) {
      rows <- data[data$implementation == runner_order[[i]], , drop = FALSE]
      values <- rows[[metric]]
      x <- i + seq(-0.13, 0.13, length.out = length(values))
      med <- median(values)
      label_y <- max(values) + diff(y_limits) * 0.03
      segments(i - 0.25, med, i + 0.25, med,
               col = runner_colors[[i]], lwd = 4.5)
      points(x, values, pch = 21, bg = runner_colors[[i]],
             col = "white", lwd = 1.3, cex = 1.45)
      text(i, label_y, labels = sprintf("median %s %s", format(round(med, 1), nsmall = 1), unit),
           pos = 3, offset = 0.2, cex = 0.92, col = "#263238")
    }
    for (line_index in seq_along(note_lines)) {
      mtext(note_lines[[line_index]], side = 1, line = 5.35 + line_index - 1,
            adj = 0, cex = 0.77, col = "#52616B", at = 0.55)
    }
  }

  grDevices::png(file.path(figures, paste0(output_stem, ".png")),
                 width = 1800, height = 1120, res = 180, bg = "white")
  plot_one()
  grDevices::dev.off()

  grDevices::svg(file.path(figures, paste0(output_stem, ".svg")),
                 width = 10, height = 6.25, bg = "white")
  plot_one()
  grDevices::dev.off()
}

draw_chart(
  metric = "max_rss_mib",
  title = "Peak memory across the comparison runs",
  y_label = "Maximum resident memory (MiB)", unit = "MiB",
  y_limits = c(850, 1800), ticks = seq(900, 1800, by = 100),
  output_stem = "peak-rss-comparison"
)

draw_chart(
  metric = "elapsed_seconds",
  title = "Elapsed time across the comparison runs",
  y_label = "Wall time (seconds)", unit = "s",
  y_limits = c(0, 60), ticks = seq(0, 60, by = 10),
  output_stem = "runtime-comparison"
)

cat("Wrote base-R charts to ", figures, "\n", sep = "")
