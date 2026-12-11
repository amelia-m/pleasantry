# Shared by compliment() and farewell(). Finiteness comes before any
# comparison, so NA, NaN and Inf get the package's message rather than R's
# "missing value where TRUE/FALSE needed"; trunc() rather than as.integer(),
# which warns and gives NA beyond the integer range. Each error adds one
# fixed joke as an "i" line; never a random one, which would use the RNG
# and change the caller's seeded results.
check_n <- function(
  n,
  kind = c("compliment", "farewell"),
  call = parent.frame()
) {
  kind <- match.arg(kind)
  if (
    !is.numeric(n) ||
      length(n) != 1 ||
      !is.finite(n) ||
      n < 1 ||
      n != trunc(n)
  ) {
    cli::cli_abort(
      c(
        "{.arg n} must be a single positive whole number.",
        i = switch(
          kind,
          compliment = "Half a compliment is just an insult with good timing.",
          farewell = "Half a goodbye is just lingering."
        )
      ),
      call = call
    )
  }
  if (n > .Machine$integer.max) {
    cli::cli_abort(
      c(
        "{.arg n} must be at most {(.Machine$integer.max)}.",
        i = "That is more {kind}s than anyone has earned. Even you."
      ),
      call = call
    )
  }
  invisible(n)
}
