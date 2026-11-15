# BMI 5352 — Lesson 1: R fundamentals and file management
# Run from the Statistical-Analysis-with-R project root:
# source("Lesson-01-R-Fundamentals/lesson01.R")
# Input: Recovered-Datasets/check.csv (your locally recovered Titanic data)
# Generated files stay in Lesson-01-R-Fundamentals/outputs/ (excluded from Git).

# Confirm the script is being run from the project root.
input_file <- file.path("Recovered-Datasets", "check.csv")
if (!file.exists(input_file)) {
  stop(paste0(
    "Cannot find ", input_file, ". Open the Statistical-Analysis-with-R project ",
    "in RStudio and verify your recovered CSV is in Recovered-Datasets/."
  ))
}

# Q1: Display current system date and time.
cat("System date:", as.character(Sys.Date()), "\n")
cat("System time:", as.character(Sys.time()), "\n")

# Q2: Import the recovered Titanic dataset; verify the reported dimensions.
titanic <- read.csv(input_file, stringsAsFactors = FALSE, check.names = FALSE)
cat("Titanic rows:", nrow(titanic), "| columns:", ncol(titanic), "\n")
stopifnot(nrow(titanic) == 1310L, ncol(titanic) == 14L)

# Prepare an output directory (do not commit generated data without permission).
output_dir <- file.path("Lesson-01-R-Fundamentals", "outputs")
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Q3: Extract rows 2 and 3, preserving every column.
selected_rows <- titanic[2:3, , drop = FALSE]
write.table(
  selected_rows,
  file = file.path(output_dir, "titanic_rows_2_and_3.txt"),
  sep = "\t", quote = TRUE, row.names = FALSE, na = ""
)

# Q4: Save and reload the imported object in an isolated environment.
save(titanic, file = file.path(output_dir, "titanic_data.RData"))
reload_env <- new.env(parent = emptyenv())
load(file.path(output_dir, "titanic_data.RData"), envir = reload_env)
stopifnot(identical(titanic, reload_env$titanic))

# Q5: Export the Titanic dataset as comma-separated text.
write.table(
  titanic,
  file = file.path(output_dir, "H1_titanic3_comma.txt"),
  sep = ",", quote = TRUE, row.names = FALSE, na = ""
)

# Q6: Create and inspect a vector.
x <- c(11, 10, 19, 2, 17, 5, 14, 1, 18, 12,
       7, 20, 3, 9, 16, 4, 15, 8, 13, 6)
cat("Number of x elements below 10:", sum(x < 10), "\n")
cat("First three elements:", paste(head(x, 3), collapse = ", "), "\n")
stopifnot(sum(x < 10) == 9L)

# Q7-Q8: Measurement scales (conceptual, no calculation required).
# Ordinal data have an order but not necessarily equal intervals.
# Ratio data have a meaningful zero and form the highest measurement level.

cat("Lesson 1 completed successfully. Outputs:", output_dir, "\n")
