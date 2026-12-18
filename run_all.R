
args <- commandArgs(trailingOnly = TRUE)
month <- if (length(args) > 0) args[1] else "2011-11"

source("R/functions.R")

raw <- read_extract(extract_path(month))
validated <- validate_extract(raw)
sales <- clean_sales(validated)
kpis <- summarise_month(sales, month)

dir.create("outputs", showWarnings = FALSE)

write_csv(kpis, file.path("outputs",
                          paste0("kpis_", sub("-", "_", month), ".csv")))