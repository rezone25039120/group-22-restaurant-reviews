# Usage: Rscript Analysis.R "path/to/Restaurant reviews.csv" [output-directory]
args <- commandArgs(trailingOnly = TRUE)
input_csv <- if (length(args)) args[1] else "../Restaurant reviews.csv"
out_dir <- if (length(args) >= 2) args[2] else "analysis_output"
restaurants <- c("AB's - Absolute Barbecues", "3B's - Buddies, Bar & Barbecue")
short_names <- c("AB's - Absolute\nBarbecues", "3B's - Buddies,\nBar & Barbecue")
alpha <- 0.05

reviews <- read.csv(input_csv, fileEncoding = "UTF-8-BOM", colClasses = "character",
                    na.strings = "", stringsAsFactors = FALSE)
stopifnot(all(c("Restaurant", "Reviewer", "Rating", "Time") %in% names(reviews)))
pair <- reviews[reviews$Restaurant %in% restaurants, ]
stopifnot(all(restaurants %in% pair$Restaurant))
pair$stamp <- as.POSIXct(pair$Time, format = "%m/%d/%Y %H:%M", tz = "UTC")
pair$day <- as.Date(pair$stamp, tz = "UTC")
stopifnot(all(restaurants %in% pair$Restaurant[!is.na(pair$day)]))

# Use the overlapping calendar days, determined from dates before rating cleanup.
first_day <- max(tapply(pair$day, pair$Restaurant, min, na.rm = TRUE))
last_day <- min(tapply(pair$day, pair$Restaurant, max, na.rm = TRUE))
start <- as.Date(first_day, origin = "1970-01-01")
end <- as.Date(last_day, origin = "1970-01-01")
stopifnot(start <= end)
window <- subset(pair, day >= start & day <= end)
unique_rows <- unique(window)
unique_rows$rating <- suppressWarnings(as.numeric(trimws(unique_rows$Rating)))
rated <- subset(unique_rows, is.finite(rating) & rating >= 1 & rating <= 5)
rated$handle <- tolower(gsub("[[:space:]]+", " ", trimws(rated$Reviewer)))
named <- subset(rated, !is.na(handle) & nzchar(handle))

# Keep the most recent eligible record per display name within each restaurant.
named <- named[order(named$stamp, decreasing = TRUE), ]
per_venue <- named[!duplicated(named[c("Restaurant", "handle")]), ]
shared <- intersect(per_venue$handle[per_venue$Restaurant == restaurants[1]],
                    per_venue$handle[per_venue$Restaurant == restaurants[2]])
eligible <- subset(per_venue, !handle %in% shared)
stopifnot(!anyDuplicated(eligible$handle))

counts <- table(Restaurant = factor(eligible$Restaurant, levels = restaurants),
                Rating = factor(eligible$rating == 5, levels = c(TRUE, FALSE),
                                labels = c("Five star", "Below five stars")))
total <- rowSums(counts)
five_star <- counts[, "Five star"]
expected <- outer(total, colSums(counts)) / sum(counts)
stopifnot(all(total > 0), all(colSums(counts) > 0))

# An expected count below five favours the exact test for this 2 x 2 table.
test <- fisher.test(counts, alternative = "two.sided", conf.level = 1 - alpha)
share <- unname(five_star / total)
gap <- share[1] - share[2]
result <- data.frame(
  restaurant = restaurants, five_star = unname(five_star),
  below_five = unname(counts[, "Below five stars"]), total = unname(total),
  proportion = share
)
audit <- data.frame(
  stage = c("CSV rows", "Candidate restaurant rows", "Valid timestamps",
            "Overlapping days", "Distinct rows", "Valid ratings", "Named reviewers",
            "One per name per restaurant", "Unique names across both restaurants"),
  rows = c(nrow(reviews), nrow(pair), sum(!is.na(pair$stamp)), nrow(window),
           nrow(unique_rows), nrow(rated), nrow(named), nrow(per_venue), nrow(eligible))
)
stats <- data.frame(
  start = start, end = end, gap = gap, odds_ratio = unname(test$estimate),
  or_ci_low = test$conf.int[1], or_ci_high = test$conf.int[2], p_value = test$p.value,
  min_expected = min(expected), alpha = alpha, shared_names = length(shared)
)

dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)
write.csv(result, file.path(out_dir, "review_counts.csv"), row.names = FALSE)
write.csv(audit, file.path(out_dir, "sample_flow.csv"), row.names = FALSE)
write.csv(stats, file.path(out_dir, "test_summary.csv"), row.names = FALSE)

pdf(file.path(out_dir, "five_star_proportions.pdf"), width = 6.5, height = 3.35,
    family = "Helvetica", useDingbats = FALSE)
par(mar = c(4.7, 4.8, 2.5, 1.3), las = 1)
positions <- barplot(100 * share, ylim = c(0, 108), axes = FALSE,
                     col = c("#176B74", "#61778F"), border = NA,
                     main = "Five-star reviews by restaurant", ylab = "Eligible reviews (%)")
axis(2, at = seq(0, 100, by = 20))
axis(1, at = positions, labels = short_names, tick = FALSE, cex.axis = 0.87)
abline(h = 0, col = "#5B6573")
text(positions, 100 * share + 6, sprintf("%.1f%% (%d/%d)", 100 * share, five_star, total),
     font = 2, cex = 0.84)
mtext("Restaurant", side = 1, line = 3.5, las = 0)
invisible(dev.off())

cat(R.version.string, "\n")
cat("Analysis period:", format(start), "to", format(end), "inclusive\n\n")
print(audit, row.names = FALSE)
cat("\nObserved counts\n")
print(addmargins(counts))
cat("\nExpected counts under equal proportions\n")
print(round(expected, 3))
print(test)
cat(sprintf("Difference (AB's minus 3B's): %.2f percentage points\n", 100 * gap))
cat(sprintf("95%% exact odds ratio interval: [%.3f, %.3f]\n",
            test$conf.int[1], test$conf.int[2]))
cat("Decision at 5%:", if (test$p.value < alpha) "reject H0" else "fail to reject H0", "\n")
