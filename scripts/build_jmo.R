#!/usr/bin/env Rscript
# From the jjstatsplot root, run Rscript --vanilla scripts/build_jmo.R [--install].
# The stock compiler can strip paletteer's lazy data even though ggstatsplot
# uses it at runtime. Work only on the new archive, before publishing/installing it.

check_palette_data <- function(jmo, repair = FALSE) {
  jmo <- normalizePath(jmo, mustWork = TRUE)
  stage <- tempfile("palette-check-")
  dir.create(stage)
  on.exit(unlink(stage, recursive = TRUE), add = TRUE)
  prefix <- "jjstatsplot/R/paletteer"
  data <- file.path(prefix, "data", paste0("Rdata.", c("rdb", "rds", "rdx")))
  desc <- file.path(prefix, "DESCRIPTION")
  hashes <- file.path(prefix, "SHA256")
  manifest <- "jjstatsplot/jamovi.yaml"
  entries <- zip::zip_list(jmo)$filename
  if (anyDuplicated(entries) || !all(c(desc, manifest) %in% entries))
    stop("Invalid jjstatsplot archive or missing paletteer package")
  zip::unzip(jmo, files = intersect(c(desc, hashes, manifest), entries), exdir = stage)
  if (repair && !any(data %in% entries)) {
    # Only use the cache that supplied this build, even if several R versions exist.
    version <- yaml::read_yaml(file.path(stage, manifest))$rVersion
    stopifnot(is.character(version), length(version) == 1L,
              grepl("^[0-9][-.0-9a-zA-Z]+$", version))
    platform <- switch(Sys.info()[["sysname"]], Darwin = "macos", Windows = "win64", "linux")
    cache <- file.path("build", paste0("R", version, "-", platform), "paletteer")
    if (!identical(read.dcf(file.path(cache, "DESCRIPTION")), read.dcf(file.path(stage, desc))))
      stop("The cached paletteer package differs from the compiler output")
    src <- file.path(cache, "data", basename(data))
    if (!all(file.exists(src)))
      stop("Reinstall paletteer with lazy data in ", dirname(cache), " and rebuild")
    dir.create(file.path(stage, prefix, "data"))
    stopifnot(all(file.copy(src, file.path(stage, data))))
    zip::zip_append(jmo, data, root = stage, include_directories = FALSE, mode = "mirror")
    entries <- zip::zip_list(jmo)$filename
  }
  if (anyDuplicated(entries) || !all(data %in% entries))
    stop("Incomplete or duplicate paletteer data in jjstatsplot archive")
  zip::unzip(jmo, files = data, exdir = stage)
  if (hashes %in% entries) {
    inventory <- readLines(file.path(stage, hashes), warn = FALSE)
    for (item in data) {
      path <- file.path(stage, item)
      sha <- digest::digest(file = path, algo = "sha256")
      if (!paste(sha, file.size(path), paste0("data/", basename(item))) %in% inventory)
        stop("Bundled paletteer inventory mismatch for ", item)
    }
  }
  # Source installs may lack SHA256. Also force the actual lazy-loaded object.
  db <- file.path(stage, prefix, "data", "Rdata")
  palettes <- new.env(parent = baseenv())
  lazyLoad(db, envir = palettes)
  stopifnot("palettes_d" %in% names(readRDS(paste0(db, ".rds"))),
            length(palettes$palettes_d) > 0L)
  message("Verified paletteer data in the jjstatsplot archive")
  invisible(TRUE)
}

build_jjstatsplot <- function(install = FALSE, flags = character(),
                              home = getOption("jamovi_home")) {
  meta <- read.dcf("DESCRIPTION")
  stopifnot(meta[1, "Package"] == "jjstatsplot",
            all(flags %in% c("--skip-remotes", "--skip-deps")))
  jmo <- paste0("jjstatsplot_", meta[1, "Version"], ".jmo")
  tmp <- tempfile(".jjstatsplot-", tmpdir = getwd(), fileext = ".jmo")
  on.exit(unlink(tmp), add = TRUE)
  compiler <- system.file("node_modules", "jamovi-compiler", package = "jmvtools",
                          mustWork = TRUE)
  node <- function(args) {
    if (system2(node::node(), shQuote(args)) != 0L)
      stop("jamovi compiler command failed")
  }
  if (is.null(home) && Sys.info()[["sysname"]] == "Linux") home <- "flatpak"
  opts <- c(if (!is.null(home)) c("--home", home),
            if (.Platform$OS.type != "windows") c("--rpath", R.home("bin")))
  node(c(file.path(compiler, "index.js"), "--build", ".", "--jmo", tmp, opts, flags))
  if (!file.exists(tmp)) stop("The jamovi compiler produced no archive")
  check_palette_data(tmp, repair = TRUE)
  if (!file.rename(tmp, jmo)) stop("Cannot publish ", jmo)
  message("Built ", jmo)
  if (install) {
    # Use the same platform-specific installer as jmvtools, without rebuilding.
    invoke <- paste(
      "import { pathToFileURL } from 'node:url';",
      "const [file, jmo, home] = process.argv.slice(1);",
      "const { default: installer } = await import(pathToFileURL(file));",
      "installer.install(jmo, home);"
    )
    node(c("--input-type=module", "-e", invoke, file.path(compiler, "installer.js"), jmo, home))
  }
  invisible(jmo)
}

if (sys.nframe() == 0L) {
  Sys.unsetenv("ELECTRON_RUN_AS_NODE")
  args <- commandArgs(trailingOnly = TRUE)
  if (length(args) == 2L && args[1L] == "--check") {
    check_palette_data(args[2L])
  } else {
    build_jjstatsplot("--install" %in% args, setdiff(args, "--install"))
  }
}
