# Lesson 02 - Categorical Clinical Data Analysis
# BMI 5352 | Statistical Analysis with R
# Reconstructed and documented from the original coursework.
# Run from the portfolio repository root:
# source("Lesson-02-Categorical-Data/lesson02.R")
# Base R only; no package installation required.

lesson_dir <- "Lesson-02-Categorical-Data"
output_dir <- file.path(lesson_dir, "outputs")
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Private, locally maintained source data: excluded from public Git tracking.
candidates <- c(
  file.path("private_data", "patients.txt"),
  file.path("Recovered-Datasets", "patients.txt"),
  file.path("Original R files", "patients.txt")
)
existing <- candidates[file.exists(candidates)]
if (length(existing) == 0L) {
  stop("Cannot find patients.txt. Place it in private_data/patients.txt at the repository root.")
}
input_path <- existing[1L]

# Q3: Import and check dimensions.
patients <- read.delim(input_path, header = TRUE, sep = "\t",
                       stringsAsFactors = FALSE, check.names = FALSE,
                       na.strings = c("", "NA"))
required <- c("X_PATIENT", "gender", "pathologic_T", "pathologic_N", "pathologic_M")
if (!all(required %in% names(patients))) {
  stop("Unexpected data columns. Expected: ", paste(required, collapse = ", "))
}
cat("Lesson 2: Clinical Oncology Categorical Data\n")
cat("Records:", nrow(patients), "| Columns:", ncol(patients), "\n")

# Data-quality note: repeated IDs and exact duplicate rows are reported,
# not silently deleted. All homework frequency tables use original records.
unique_ids <- length(unique(patients$X_PATIENT[!is.na(patients$X_PATIENT)]))
repeated_id_rows <- sum(duplicated(patients$X_PATIENT) & !is.na(patients$X_PATIENT))
exact_duplicate_rows <- sum(duplicated(patients))
cat("Unique patient IDs:", unique_ids,
    "| Repeated-ID rows:", repeated_id_rows,
    "| Exact duplicate rows:", exact_duplicate_rows, "\n")
quality <- data.frame(
  metric = c("observed_records", "columns", "distinct_patient_ids",
             "repeated_patient_id_rows", "exact_duplicate_rows"),
  value = c(nrow(patients), ncol(patients), unique_ids,
            repeated_id_rows, exact_duplicate_rows)
)
write.csv(quality, file.path(output_dir, "data_quality_summary.csv"), row.names = FALSE)

# Q4-Q5: Categorical variables and T-stage frequency table.
# T/N/M codes ending in X indicate an unknown or unassessable stage, not zero.
cat("Categorical variables: gender, pathologic_T, pathologic_N, pathologic_M\n")
t_stage <- table(patients$pathologic_T, useNA = "ifany")
print(t_stage)
write.csv(data.frame(pathologic_T = names(t_stage), n = as.integer(t_stage)),
          file.path(output_dir, "pathologic_T_frequency.csv"), row.names = FALSE)

# Q6: Gender bar chart.
gender_counts <- table(patients$gender, useNA = "ifany")
png(file.path(output_dir, "gender_bar_chart.png"), width = 1000, height = 650, res = 130)
barplot(gender_counts, main = "Patient records by gender",
        xlab = "Gender", ylab = "Number of records", col = "steelblue")
dev.off()

# Q7: N-stage pie chart, retaining NX.
n_counts <- table(patients$pathologic_N, useNA = "ifany")
png(file.path(output_dir, "pathologic_N_pie_chart.png"), width = 1000, height = 700, res = 130)
pie(n_counts, main = "Pathological N stage (record counts)",
    labels = paste(names(n_counts), "(n=", as.integer(n_counts), ")", sep = ""),
    col = grDevices::hcl.colors(length(n_counts), palette = "Set 2"))
dev.off()

# Q8: Contingency table and marginal totals.
t_by_gender <- table(patients$pathologic_T, patients$gender, useNA = "ifany")
print(addmargins(t_by_gender))
write.csv(as.data.frame.matrix(addmargins(t_by_gender)),
          file.path(output_dir, "pathologic_T_by_gender_with_margins.csv"))

# Q9: Segmented bar chart, M stage within gender.
# Each bar totals 100% to make distributions comparable across genders.
m_by_gender <- table(patients$pathologic_M, patients$gender, useNA = "ifany")
write.csv(as.data.frame.matrix(m_by_gender),
          file.path(output_dir, "pathologic_M_by_gender_counts.csv"))
within_gender <- prop.table(m_by_gender, margin = 2L)
png(file.path(output_dir, "pathologic_M_by_gender_segmented.png"),
    width = 1100, height = 700, res = 130)
barplot(within_gender, beside = FALSE, ylim = c(0, 1),
        col = grDevices::hcl.colors(nrow(within_gender), palette = "Set 2"),
        main = "Pathological M stage distribution within gender",
        xlab = "Gender", ylab = "Proportion of records")
legend("topright", legend = rownames(within_gender),
       fill = grDevices::hcl.colors(nrow(within_gender), palette = "Set 2"),
       title = "M stage", bty = "n")
dev.off()

# Q2: Berkeley admissions example. Distinguish share of ALL admitted
# applicants from admission RATE within each group.
berkeley <- data.frame(program = 1:3,
                       male_admitted = c(511, 352, 137),
                       male_applied = c(825, 560, 407),
                       female_admitted = c(89, 17, 132),
                       female_applied = c(108, 25, 375))
total_admitted <- sum(berkeley$male_admitted, berkeley$female_admitted)
total_applied <- sum(berkeley$male_applied, berkeley$female_applied)
cat(sprintf("Overall admitted: %.2f%%\n", 100 * total_admitted / total_applied))
cat(sprintf("Male applicants admitted: %.2f%%\n",
            100 * sum(berkeley$male_admitted) / sum(berkeley$male_applied)))
cat(sprintf("Female applicants admitted: %.2f%%\n",
            100 * sum(berkeley$female_admitted) / sum(berkeley$female_applied)))
cat(sprintf("Among admitted applicants, male share: %.2f%%\n",
            100 * sum(berkeley$male_admitted) / total_admitted))
cat(sprintf("Among admitted applicants, female share: %.2f%%\n",
            100 * sum(berkeley$female_admitted) / total_admitted))
write.csv(berkeley, file.path(output_dir, "berkeley_admissions_input.csv"), row.names = FALSE)
cat("Lesson 2 completed successfully. Outputs:", output_dir, "\n")
