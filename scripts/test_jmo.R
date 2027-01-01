#!/usr/bin/env Rscript
# Exercise the actual bundled packages in a fresh R process.
# Rscript --vanilla scripts/test_jmo.R path/to/jjstatsplot.jmo
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) == 1L)
archive <- normalizePath(args[1L], mustWork = TRUE)
source("scripts/build_jmo.R")
check_palette_data(archive)

root <- tempfile("jjstatsplot-test-")
dir.create(root)
members <- zip::zip_list(archive)$filename
zip::unzip(archive, files = grep("^jjstatsplot/R/.+[^/]$", members, value = TRUE), exdir = root)
lib <- file.path(root, "jjstatsplot", "R")
.libPaths(c(lib, .libPaths()))
for (package in c("paletteer", "ggstatsplot")) {
  installed <- getNamespaceInfo(loadNamespace(package), "path")
  stopifnot(identical(normalizePath(installed), normalizePath(file.path(lib, package))))
}

set.seed(27)
data <- data.frame(group = rep(LETTERS[1:3], each = 50), category = rep(letters[1:3], 50),
                   value = sin(1:150) + cos((1:150) / 11), id = rep(1:50, 3))
grDevices::pdf(NULL)
print(ggstatsplot::ggbarstats(data = data, x = group, y = category))
print(ggstatsplot::ggpiestats(data = data, x = category, y = group))
print(ggstatsplot::ggbetweenstats(data = data, x = group, y = value))
print(ggstatsplot::ggwithinstats(data = data, x = group, y = value, subject.id = id))
invisible(grDevices::dev.off())
message("PASS bar, pie, independent and paired plots from the bundled packages")
