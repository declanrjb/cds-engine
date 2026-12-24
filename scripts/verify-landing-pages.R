library(tidyverse)
library(googlesheets4)

df <- read_csv('data/landing-pages_master.csv')

df <- df |> 
  select(UNITID, INSTNM, WEBADDR, landing_page) |> 
  unique()

adm_data <- read_csv('data/ipeds/selective-colleges.csv')

df <- df |>
  mutate(
    is_selective = UNITID |>
      lapply(function(x) {x %in% adm_data$UNITID}) |>
      unlist()
  ) |>
  arrange(desc(is_selective))

# df |>
#   write_sheet('https://docs.google.com/spreadsheets/d/1wU-LwdTaqCAHAwRnoJIVPeUOmGb4rcnZ9QGKizqEmnA/edit?gid=0#gid=0', sheet='Sheet1')

df <- read_csv('data/landing-pages_master.csv')

cleaned_links <- read_sheet('https://docs.google.com/spreadsheets/d/1wU-LwdTaqCAHAwRnoJIVPeUOmGb4rcnZ9QGKizqEmnA/edit?gid=0#gid=0')

cleaned_links <- cleaned_links |>
  select(UNITID, landing_page)

df <- df |>
  select(!landing_page)

df <- df |>
  left_join(cleaned_links, by='UNITID')

df |>
  write.csv('data/landing-pages_master.csv', row.names=FALSE)
