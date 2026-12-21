tutorial_names <- function() {
  learnr2::available_tutorials(package = "openintro.statistics")$name
}

test_that("every tutorial directory holds a .qmd", {
  tutorials <- learnr2::available_tutorials(package = "openintro.statistics")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")
  expect_true(all(tutorials$format == "quarto"))
})

test_that("each tutorial's file name and download prefix match its directory", {
  tutorials <- learnr2::available_tutorials(package = "openintro.statistics")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")

  for (i in seq_len(nrow(tutorials))) {
    name <- tutorials$name[i]
    expect_equal(basename(tutorials$path[i]), paste0(name, ".qmd"), label = name)
    contents <- paste(readLines(tutorials$path[i], warn = FALSE), collapse = "\n")
    expect_match(contents, paste0('filename_prefix = "', name, '"'),
                 fixed = TRUE, label = name)
  }
})

test_that("every tutorial passes learnr2's checks", {
  testthat::skip_on_cran()
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  expect_no_error(learnr2::check_tutorials(
    "openintro.statistics", render = !is.null(quarto::quarto_path())
  ))
})

test_that("every tutorial file has a portable path", {
  root <- system.file("tutorials", package = "openintro.statistics")
  skip_if(!nzchar(root), "No tutorials installed")
  files <- list.files(root, recursive = TRUE)
  paths <- file.path("openintro.statistics", "inst", "tutorials", files)
  long <- paths[nchar(paths, type = "bytes") > 100]
  expect_equal(long, character(0))
})

tutorial_lines <- function(name) {
  dir <- system.file("tutorials", name, package = "openintro.statistics")
  qmd <- list.files(dir, pattern = "\\.qmd$", full.names = TRUE)[1]
  readLines(qmd, warn = FALSE)
}

test_that("tutorial images exist and are used", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    dir <- system.file("tutorials", name, package = "openintro.statistics")
    lines <- tutorial_lines(name)
    refs <- unlist(regmatches(lines, gregexpr("images/[^)\"' ]+", lines)))
    files <- list.files(file.path(dir, "images"))

    for (ref in refs) {
      expect_true(file.exists(file.path(dir, ref)), label = paste(name, ref))
    }
    for (file in files) {
      expect_true(paste0("images/", file) %in% refs,
                  label = paste(name, file, "is used"))
    }
  }
})

test_that("tutorials follow the book-text, caching, and help-page rules", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    lines <- tutorial_lines(name)
    chapter <- as.integer(sub(".*ordering:\\s*", "",
                              grep("^\\s+ordering:", lines, value = TRUE)[1]))

    expect_true(any(grepl("CC BY-SA 3.0 license", lines, fixed = TRUE)),
                label = paste(name, "acknowledges the book's license"))
    expect_false(any(grepl("cache: true|analysis_cache", lines)),
                 label = paste(name, "does no caching"))
    expect_equal(sum(grepl("run \\?[A-Za-z]", lines)),
                 if (chapter <= 3) 1 else 0,
                 label = paste(name, "help-page exercises"))
  }
})

test_that("every download URL points at a file in its tutorial's data/", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")
  prefix <- "https://github.com/learnr2-tutorials/openintro.statistics/raw/refs/heads/main/inst/tutorials/"

  for (name in tutorial_names()) {
    lines <- tutorial_lines(name)
    urls <- unique(unlist(regmatches(
      lines, gregexpr("https://[^ )`\"]*openintro\\.statistics[^ )`\"]*/data/[^ )`\"]+", lines)
    )))
    for (url in urls) {
      expect_true(startsWith(url, paste0(prefix, name, "/data/")), label = url)
      file <- system.file("tutorials", name, "data", basename(url),
                          package = "openintro.statistics")
      expect_true(nzchar(file), label = paste(url, "exists"))
    }
  }
})

test_that("tutorials have default components", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    dir <- system.file("tutorials", name, package = "openintro.statistics")
    qmd <- list.files(dir, pattern = "\\.qmd$", full.names = TRUE)[1]
    contents <- paste(readLines(qmd), collapse = "\n")
    expect_match(contents, "learnr2::student_info()", fixed = TRUE, label = name)
    expect_match(contents, "learnr2::download_answers_button(", fixed = TRUE, label = name)
  }
})
