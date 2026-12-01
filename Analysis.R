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

audit <- data.frame(
  stage = c("CSV rows", "Candidate restaurant rows", "Valid timestamps",
            "Overlapping days", "Distinct rows", "Valid ratings", "Named reviewers",
            "One per name per restaurant", "Unique names across both restaurants"),
  rows = c(nrow(reviews), nrow(pair), sum(!is.na(pair$stamp)), nrow(window),
           nrow(unique_rows), nrow(rated), nrow(named), nrow(per_venue), nrow(eligible))
)

dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)
write.csv(audit, file.path(out_dir, "sample_flow.csv"), row.names = FALSE)
cat("Analysis period:", format(start), "to", format(end), "inclusive\n\n")
print(audit, row.names = FALSE)