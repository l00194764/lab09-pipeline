
library(targets)
library(tarchetypes)

tar_option_set(packages = c("tidyverse", "pointblank"))

tar_source()

month <- Sys.getenv("PIPELINE_MONTH", unset = "2011-11")
raw_path <- Sys.getenv("PIPELINE_FILE", unset = extract_path(month))

list(
  tar_target(raw_file, raw_path, format = "file"),
  tar_target(raw, read_extract(raw_file)),
  tar_target(validated, validate_extract(raw)),
  tar_target(sales, clean_sales(validated)),
  tar_target(kpis, summarise_month(sales, month)),
  tar_target(top_products, top_by(sales, Description)),
  tar_target(top_countries, top_by(sales, Country)),
  tar_quarto(report, "reports/monthly_report.qmd",
             execute_params = list(month = month)),
  tar_target(published, publish_report(report, month), format = "file")
)