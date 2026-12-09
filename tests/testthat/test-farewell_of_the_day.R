test_that("farewell_of_the_day() returns a single farewell", {
  result <- farewell_of_the_day("2026-01-01")
  expect_type(result, "character")
  expect_length(result, 1)
})

test_that("farewell_of_the_day() is reproducible for the same date", {
  a <- farewell_of_the_day("2026-03-14", mood = "grumpy")
  b <- farewell_of_the_day("2026-03-14", mood = "grumpy")
  expect_identical(a, b)
})

test_that("farewell_of_the_day() does not disturb the global RNG state", {
  before <- withr::with_seed(99, runif(5))
  after <- withr::with_seed(99, {
    farewell_of_the_day("2026-06-01")
    runif(5)
  })

  expect_identical(before, after)
})

test_that("farewell_of_the_day() leaves no .Random.seed when there was none", {
  withr::local_preserve_seed()
  if (exists(".Random.seed", envir = globalenv(), inherits = FALSE)) {
    rm(".Random.seed", envir = globalenv())
  }

  farewell_of_the_day("2026-06-01")

  expect_false(exists(".Random.seed", envir = globalenv(), inherits = FALSE))
})

test_that("farewell_of_the_day() errors for an invalid date", {
  expect_snapshot(farewell_of_the_day("not a date"), error = TRUE)
  expect_snapshot(
    farewell_of_the_day(c("2026-01-01", "2026-01-02")),
    error = TRUE
  )
})
