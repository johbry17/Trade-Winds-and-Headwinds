# plot_overview.R — Overview figures
# Four figures for the Overview page:
#   1. Visitor arrivals (air, cruise, total)
#   2. Visitor expenditure (nominal and real)
#   3. Historical recovery trajectories (four facets)
#   4. Latest available observations (endpoint comparison)
#
# Run from the project root. Uses the project's existing palette, theme,
# shock annotations, and source-note helpers.

library(ggplot2)
library(dplyr)
library(readr)
library(tidyr)
library(scales)
library(patchwork)

source("R/palette.R")
source("R/theme_trade_winds.R")
source("R/annotations.R")
source("R/scales.R")


# ---------------------------------------------------------------------------
# Shared data helper: indexed recovery series
# ---------------------------------------------------------------------------
.build_overview_recovery_data <- function() {
  visitors <- read_csv(
    "data/processed/visitors_annual.csv",
    show_col_types = FALSE
  )

  fred <- read_csv(
    "data/processed/employment_fred_annual.csv",
    show_col_types = FALSE
  )

  af <- read_csv(
    "data/processed/bea_af_real.csv",
    show_col_types = FALSE
  )

  index_series <- function(year, value, base_year = 2016) {
    base <- value[year == base_year]

    if (
      length(base) != 1 ||
      is.na(base) ||
      base == 0
    ) {
      return(rep(NA_real_, length(value)))
    }

    value / base * 100
  }

  bind_rows(
    # Visitor arrivals
    tibble(
      year = visitors$year,
      value = visitors$air_visitors,
      series = "Air arrivals",
      group = "Visitor arrivals"
    ) |>
      mutate(index = index_series(year, value)),

    tibble(
      year = visitors$year,
      value = visitors$cruise_passengers,
      series = "Cruise passengers",
      group = "Visitor arrivals"
    ) |>
      mutate(index = index_series(year, value)),

    # Visitor expenditure
    tibble(
      year = visitors$year,
      value = visitors$expenditures_total,
      series = "Visitor spending, nominal",
      group = "Visitor spending"
    ) |>
      mutate(index = index_series(year, value)),

    tibble(
      year = visitors$year,
      value = visitors$expenditures_total_real,
      series = "Visitor spending, real",
      group = "Visitor spending"
    ) |>
      mutate(index = index_series(year, value)),

    # Accommodation
    tibble(
      year = visitors$year,
      value = visitors$hotel_rooms,
      series = "Hotel rooms",
      group = "Accommodation"
    ) |>
      mutate(index = index_series(year, value)),

    # Labor and industry
    tibble(
      year = fred$year,
      value = fred$emp_sa_avg,
      series = "L&H employment",
      group = "Labor and industry"
    ) |>
      mutate(index = index_series(year, value)),

    tibble(
      year = af$year,
      value = af$af_real,
      series = "A&F real value added",
      group = "Labor and industry"
    ) |>
      mutate(index = index_series(year, value))
  ) |>
    filter(
      year >= 2012,
      !is.na(index),
      !(series == "L&H employment" & year > 2025)
    )
}


# ---------------------------------------------------------------------------
# Shared series styling
# ---------------------------------------------------------------------------
.overview_series_colors <- function(pal) {
  c(
    "Air arrivals" = pal$air_visitors,
    "Cruise passengers" = pal$cruise,
    "Visitor spending, nominal" = pal$nps_viis,
    "Visitor spending, real" = pal$total,
    "Hotel rooms" = pal$rooms,
    "L&H employment" = pal$employment,
    "A&F real value added" = pal$value_added
  )
}


# ---------------------------------------------------------------------------
# Fig OV 1 — Visitor arrivals
# ---------------------------------------------------------------------------
plot_overview_arrivals <- function(mode = "light") {
  pal <- tw_palette(mode)

  df <- read_csv(
    "data/processed/visitors_annual.csv",
    show_col_types = FALSE
  )

  long <- df |>
    select(year, air_visitors, cruise_passengers, total_visitors) |>
    pivot_longer(
      cols = c(air_visitors, cruise_passengers, total_visitors),
      names_to = "series",
      values_to = "value"
    ) |>
    mutate(
      series = recode(
        series,
        air_visitors = "Air arrivals",
        cruise_passengers = "Cruise passengers",
        total_visitors = "Total visitors"
      )
    )

  # Baseline and endpoint values, indexed to 2016 = 100%
  annotations <- long |>
    filter(year %in% c(2016, 2024), !is.na(value)) |>
    select(series, year, value) |>
    pivot_wider(names_from = year, values_from = value) |>
    mutate(
      pct = round(`2024` / `2016` * 100),
      start_label = "100%",
      end_label = paste0(pct, "%"),
      end_label = paste0(series, "\n ", end_label),
      nudge_y = case_when(
        series == "Air arrivals" ~ 60,
        series == "Cruise passengers" ~ 80,
        series == "Total visitors" ~ 60,
        TRUE ~ 0
      )
    )

  anchor_points <- long |>
    filter(!is.na(value), year %in% c(2016, 2024))

  line_widths <- c(
    "Air arrivals" = 1.1,
    "Cruise passengers" = 1.1,
    "Total visitors" = 0.8
  )

  p <- ggplot(
    long,
    aes(x = year, y = value, color = series)
  ) +
    geom_line(
      aes(linewidth = series),
      na.rm = TRUE
    ) +
    geom_point(
      data = anchor_points,
      aes(x = year, y = value, color = series),
      size = 2,
      na.rm = TRUE
    ) +
    scale_linewidth_manual(
      values = line_widths,
      guide = "none"
    ) +
    scale_color_manual(
      values = c(
        "Air arrivals" = pal$air_visitors,
        "Cruise passengers" = pal$cruise,
        "Total visitors" = pal$total
      )
    ) +
    # 2016 baseline labels
    geom_text(
      data = annotations,
      aes(
        x = 2016,
        y = `2016`,
        label = start_label,
        color = series
      ),
      vjust = -1,
      hjust = 0.1,
      size = 2.9,
      show.legend = FALSE
    ) +
    # 2024 endpoint labels
    geom_text(
      data = annotations,
      aes(
        x = 2024,
        y = `2024` + nudge_y,
        label = end_label,
        color = series
      ),
      hjust = -0.08,
      size = 2.9,
      lineheight = 0.9,
      show.legend = FALSE
    ) +
    scale_x_continuous(
      breaks = seq(2000, 2024, 4),
      expand = expansion(mult = c(0.01, 0.16))
    ) +
    scale_y_continuous(
      labels = label_comma(),
      expand = expansion(mult = c(0.02, 0.08))
    ) +
    labs(
      x = NULL,
      y = "Annual visitors",
      title = "Air Arrivals Surpassed Baseline; Cruise Traffic Has Not",
      subtitle = "2016 and 2024 marked for comparison",
      caption = paste0(
        "Source: USVIBER Annual Tourism Indicators."
      )
    ) +
    theme_tw(mode) +
    theme(legend.position = "none")

  add_shocks(p, mode = mode)
}


# ---------------------------------------------------------------------------
# Fig OV 2 — Visitor expenditure
# ---------------------------------------------------------------------------
plot_overview_expenditure <- function(mode = "light") {
  pal <- tw_palette(mode)

  df <- read_csv(
    "data/processed/visitors_annual.csv",
    show_col_types = FALSE
  )

  long <- df |>
    select(year, expenditures_total, expenditures_total_real) |>
    pivot_longer(
      cols = c(expenditures_total, expenditures_total_real),
      names_to = "series",
      values_to = "value"
    ) |>
    mutate(
      series = recode(
        series,
        expenditures_total = "Nominal",
        expenditures_total_real = "Real (2016 USD)"
      )
    )

  endpoints <- long |>
    filter(year == 2024, !is.na(value))

  percentages <- long |>
    filter(year %in% c(2016, 2024), !is.na(value)) |>
    select(series, year, value) |>
    pivot_wider(names_from = year, values_from = value) |>
    mutate(
      pct = paste0(round(`2024` / `2016` * 100), "%")
    )

  reference <- long |>
    filter(year == 2016, series == "Real (2016 USD)") |>
    pull(value)

  p <- ggplot(
    long,
    aes(x = year, y = value, color = series)
  ) +
    geom_line(
      aes(linetype = series),
      linewidth = 1.1,
      na.rm = TRUE
    ) +
    geom_hline(
      yintercept = reference,
      color = pal$benchmark,
      linewidth = 0.5
    ) +
    annotate(
      "text",
      x = 2000,
      y = reference,
      label = "2016 level (100%)",
      color = pal$benchmark,
      hjust = 0,
      vjust = -0.5,
      size = 2.9
    ) +
    scale_color_manual(
      values = c(
        "Nominal" = pal$nps_viis,
        "Real (2016 USD)" = pal$total
      )
    ) +
    scale_linetype_manual(
      values = c(
        "Nominal" = "solid",
        "Real (2016 USD)" = "solid"
      ),
      guide = "none"
    ) +
    # Endpoint labels
    geom_text(
      data = endpoints,
      aes(label = series),
      hjust = .6,
      vjust = -0.45,
      size = 2.9,
      show.legend = FALSE
    ) +
    # Percent change labels
    geom_text(
      data = percentages,
      aes(
        x = 2024,
        y = `2024`,
        label = pct,
        color = series
      ),
      hjust = -0.08,
      vjust = 1.5,
      size = 2.9,
      show.legend = FALSE
    ) +
    scale_x_continuous(
      breaks = seq(2000, 2024, 4),
      expand = expansion(mult = c(0.01, 0.05))
    ) +
    scale_y_continuous(
      labels = label_dollar(suffix = "M"),
      expand = expansion(mult = c(0.02, 0.1))
    ) +
    labs(
      x = NULL,
      y = "Visitor expenditure (millions USD)",
      title = "Visitor Spending Nearly Recovered in Dollars, Not Purchasing Power",
      subtitle = "Current dollars compared with approximate inflation-adjusted expenditure",
      caption = paste0(
        "Source: USVIBER. ",
        "Real expenditure is approximate, adjusted using mainland CPI-U as an inflation proxy; it is not a USVI-specific price index."
      )
    ) +
    theme_tw(mode) +
    theme(legend.position = "none")

  add_shocks(p, mode = mode)
}


# ---------------------------------------------------------------------------
# Fig OV 3 — Historical recovery trajectories, four facets
# ---------------------------------------------------------------------------
plot_overview_trajectories <- function(mode = "light") {
  pal <- tw_palette(mode)
  df <- .build_overview_recovery_data()

  series_order <- c(
    "Air arrivals",
    "Cruise passengers",
    "Visitor spending, nominal",
    "Visitor spending, real",
    "Hotel rooms",
    "L&H employment",
    "A&F real value added"
  )

  group_order <- c(
    "Visitor arrivals",
    "Accommodation",
    "Visitor spending",
    "Labor and industry"
  )

  df <- df |>
    mutate(
      group = factor(group, levels = group_order),
      series = factor(series, levels = series_order)
    )

  endpoint_points <- df |>
    group_by(group, series) |>
    filter(year == max(year)) |>
    ungroup()

  colors <- .overview_series_colors(pal)

  p <- ggplot(
    df,
    aes(x = year, y = index, color = series)
  ) +
    geom_hline(
      yintercept = 100,
      color = pal$benchmark,
      linewidth = 0.5
    ) +
    geom_line(
      linewidth = 0.9,
      na.rm = TRUE
    ) +
    geom_point(
      data = endpoint_points,
      size = 1.7,
      na.rm = TRUE
    ) +
    facet_wrap(
      ~group,
      ncol = 2,
      scales = "fixed"
    ) +
    scale_color_manual(
      values = colors,
      breaks = series_order,
      drop = FALSE,
      name = NULL,
      guide = guide_legend(
        ncol = 4,
        byrow = TRUE,
        override.aes = list(linewidth = 1.1, size = 2.2)
      )
    ) +
    scale_x_continuous(
      breaks = c(2012, 2017, 2020, 2025),
      expand = expansion(mult = c(0.02, 0.06))
    ) +
    scale_y_continuous(
      labels = label_percent(scale = 1),
      breaks = seq(0, 120, 20)
    ) +
    coord_cartesian(ylim = c(20, 125)) +
    labs(
      x = NULL,
      y = "Index (2016 = 100)",
      title = "Visitors Returned Faster Than the Tourism Economy Recovered",
      subtitle = "Selected indicators indexed independently to 2016 = 100",
      caption = paste0(
        "Sources: USVIBER, FRED/BLS, BEA. ",
        "Each series is independently indexed to 2016 = 100; the series begin in 2012 and latest observation years differ.",
        "\nLeisure & Hospitality employment and Accommodation & Food Services value added cover broader industries, not tourism alone.",
        "\nReal visitor spending is approximate, adjusted using mainland CPI-U."
      ),
    ) +
    theme_tw(mode) +
    theme(
      legend.position = "bottom",
      legend.box = "horizontal",
      legend.title = element_blank(),
      legend.text = element_text(size = rel(0.82)),
      panel.spacing = grid::unit(12, "pt"),
      strip.background = element_rect(
        fill = if (mode == "light") "#ece8e0" else "#132535",
        color = pal$grid_major_y
      ),
      strip.text = element_text(
        color = pal$text_primary,
        size = rel(0.82),
        face = "bold"
      )
    )

  add_shocks(p, mode = mode)
}


# ---------------------------------------------------------------------------
# Fig OV 4 — Latest available observations
# ---------------------------------------------------------------------------
plot_overview_endpoints <- function(mode = "light") {
  pal <- tw_palette(mode)
  df <- .build_overview_recovery_data()

  series_order <- c(
    "Air arrivals",
    "Cruise passengers",
    "Visitor spending, nominal",
    "Visitor spending, real",
    "Hotel rooms",
    "L&H employment",
    "A&F real value added"
  )

  group_order <- c(
    "Visitor arrivals",
    "Visitor spending",
    "Accommodation",
    "Labor and industry"
  )

  endpoints <- df |>
    group_by(series, group) |>
    filter(year == max(year)) |>
    ungroup() |>
    mutate(
      series = factor(series, levels = series_order),
      label = paste0(as.character(series), " · ", year)
    ) |>
    # arrange(group, series) |>
    arrange(desc(index)) |>
    mutate(
      label_order = factor(label, levels = rev(label)),
      endpoint_color = unname(
        .overview_series_colors(pal)[as.character(series)]
      )
    )

  p <- ggplot(
    endpoints,
    aes(x = index, y = label_order, color = endpoint_color)
  ) +
    geom_vline(
      xintercept = 100,
      color = pal$benchmark,
      linewidth = 0.6
    ) +
    geom_segment(
      aes(
        x = 100,
        xend = index,
        y = label_order,
        yend = label_order
      ),
      linewidth = 0.8,
      na.rm = TRUE
    ) +
    geom_point(
      size = 3.2,
      na.rm = TRUE
    ) +
    geom_text(
      aes(label = paste0(round(index), "%")),
      hjust = ifelse(endpoints$index >= 100, -0.35, 1.35),
      size = 2.8,
      show.legend = FALSE
    ) +
    scale_color_identity(guide = "none") +
    scale_x_continuous(
      breaks = seq(60, 120, 20),
      expand = expansion(mult = c(0.12, 0.18))
    ) +
    labs(
      x = "Latest observation, % of 2016",
      y = NULL,
      title = "Air Arrivals Are the Exception",
      subtitle = "Latest available observation for each indicator; endpoint years differ"
    ) +
    theme_tw(mode) +
    theme(
      panel.grid.major.y = element_blank(),
      axis.line.y = element_blank(),
      legend.position = "none"
    )

  p +
    plot_annotation(
      caption = paste0(
          "Sources: USVIBER, FRED/BLS, BEA. ",
          "Each series is independently indexed to 2016 = 100. ",
          "Real visitor expenditure is approximate, adjusted using mainland CPI-U.",
          "\nLeisure & Hospitality employment and Accommodation & Food Services value added cover broader industries, not tourism alone."
      ),
      theme = theme_tw(mode) +
        theme(
          plot.caption = element_text(
            color = pal$text_caption,
            size = rel(0.72),
            hjust = 0
          )
        )
    )
}
