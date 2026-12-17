# Each test skips rather than fails if no tutorials are installed.

tutorial_names <- function() {
  learnr2::available_tutorials(package = "primer.tutorials")$name
}

# The making-tutorials guide (section 8, "Files and format") requires each
# tutorial's .qmd file name and its download-answers filename_prefix to equal
# the directory name.
test_that("each tutorial's file name and download prefix match its directory", {
  tutorials <- learnr2::available_tutorials(package = "primer.tutorials")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")

  for (i in seq_len(nrow(tutorials))) {
    name <- tutorials$name[i]
    expect_equal(basename(tutorials$path[i]), paste0(name, ".qmd"), label = name)
    contents <- paste(readLines(tutorials$path[i], warn = FALSE), collapse = "\n")
    expect_match(contents, paste0('filename_prefix = "', name, '"'),
                 fixed = TRUE, label = name)
  }
})

# learnr2's one-call check for a content package: check_tutorial()'s static
# checks on every tutorial, a real render of each, and a check that each
# rendered page's download names this package, its version, and the tutorial.
#
# The `prefix` check is skipped. It looks for a bare `question(` in a chunk and
# so misreads the canonical definition of Temperance, which contains the words
# "the question(s) with which we began". A truly unprefixed call still fails
# the render, which this test also runs.
test_that("every tutorial passes learnr2's checks", {
  testthat::skip_on_cran() # Rendering needs the Quarto CLI.
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  expect_no_error(learnr2::check_tutorials(
    "primer.tutorials",
    render = !is.null(quarto::quarto_path()),
    skip = "prefix"
  ))
})
