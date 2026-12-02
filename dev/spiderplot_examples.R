data("Africa_climate")

levels(Africa_climate$Month) <- c(1:12)

bp <- biplot(Africa_climate, scaled = TRUE) |>
  PCA(group.aes = Africa_climate$Region) |>
  samples(col = scales::hue_pal()(10),
          label.name = Africa_climate$Year) |>
  axes(which = NULL)

res <- bp |> movegpa(time.var = "Year", group.var = "Region", move = FALSE)

res |> movespider(which.group = "ARP")
res |> movespider(item.var = "Month",
                  which.group = c("ARP", "MED"), hulls = TRUE)

res |> movespider()


library(biplotEZ)
library(moveEZ)
library(dplyr)

data("Africa_climate")

Africa_yearly <- Africa_climate |>
  group_by(Year, Region) |>
  summarise(across(where(is.numeric), mean), .groups = "drop") |>
  arrange(Year, Region) |>
  as.data.frame()

table(Africa_yearly$Year)   # must be 10 for each Year

bp <- biplot(Africa_yearly, scaled = TRUE) |> PCA()

res <- bp |> movegpa(time.var = "Year", group.var = "Region",
                     hulls = FALSE, move = FALSE)

source("movespider.R")
sp <- res |> movespider(hulls = TRUE)

sp$spider.ss.time   # residual SS per Year
sp$spider.ss.item   # residual SS per Region


bp <-

  res <- bp |> movegpa(time.var = "Year", group.var = "Region", move = FALSE)

res |> movespider(which.group = "ARP")
res |> movespider(item.var = "Month",
                  which.group = c("ARP", "MED"), hulls = TRUE)
