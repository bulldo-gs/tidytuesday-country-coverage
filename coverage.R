# Run beside the pinned catholic_miracles.csv. See README.md.

records <- read.csv("catholic_miracles.csv", colClasses = "character",
                    na.strings = c("", "NA"), check.names = FALSE)
known <- function(x) !is.na(x) & nzchar(trimws(x)) & trimws(x) != "NA"
stopifnot(nrow(records) == 1990L, !anyDuplicated(records$event_id),
          sum(known(records$country)) == 1799L)
cat("Baseline:", nrow(records), "unique rows;", sum(known(records$country)),
    "recorded countries;", sum(!known(records$country)), "missing.\n")

summarize <- function(data) {
  categories <- sort(unique(data$category))
  groups <- factor(data$category, levels = categories)
  total <- as.integer(table(groups))
  with_country <- as.integer(table(groups[known(data$country)]))
  data.frame(category = categories, total = total, with_country = with_country,
             coverage = 100 * with_country / total,
             all_share = 100 * total / sum(total),
             known_share = 100 * with_country / sum(with_country))
}
baseline <- summarize(records)
print(transform(baseline, coverage = round(coverage, 3),
                all_share = round(all_share, 3), known_share = round(known_share, 3)),
      row.names = FALSE)

mark_one_as_known <- FALSE
case_id <- "INC_1677"
trial <- records
i <- which(trial$event_id == case_id)
stopifnot(length(i) == 1L, !known(trial$country[i]))
if (mark_one_as_known) trial$country[i] <- "HYPOTHETICAL_ONLY"
changed <- summarize(trial)
cat("Selected case:", case_id, " | switched on:", mark_one_as_known,
    " | recorded-country denominator:", sum(changed$with_country), "\n")
comparison <- data.frame(category = changed$category,
  coverage_before = round(baseline$coverage, 3), coverage_after = round(changed$coverage, 3),
  all_share = round(changed$all_share, 3), known_share_before = round(baseline$known_share, 3),
  known_share_after = round(changed$known_share, 3))
print(comparison, row.names = FALSE)

par(mar = c(4, 10, 3, 1))
barplot(rbind(changed$all_share, changed$known_share), beside = TRUE, horiz = TRUE,
        names.arg = changed$category, las = 1, col = c("#226567", "#ac502d"),
        border = NA, xlim = c(0, 100), xlab = "Share of the selected population (%)",
        main = "Catalogue composition with two denominators")
legend("bottomright", legend = c("All rows", "Country recorded"),
       fill = c("#226567", "#ac502d"), bty = "n", cex = 0.8)
