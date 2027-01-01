# Trade Winds & Headwinds

## Twenty-Five Years of Tourism and Economic Change in the U.S. Virgin Islands (2000–2025)

*Hurricanes Irma and Maria devastated the U.S. Virgin Islands in 2017. Then came COVID. Nearly a decade later, how has the U.S. Virgin Islands tourism economy recovered?*

🔗 [Read the published study](https://johbry17.github.io/Trade-Winds-and-Headwinds/)

## Contents

- [The study](#the-study)
- [Published site](#published-site)
- [Key findings](#key-findings)
- [Selected analysis](#selected-analysis)
- [Research design](#research-design)
- [Figures](#figures)
- [Data sources](#data-sources)
- [Data quality and limitations](#data-quality-and-limitations)
- [Repository and reproducibility](#repository-and-reproducibility)
  - [Environment](#environment)
  - [Analysis workflow](#analysis-workflow)
  - [Data pipeline and visualization](#data-pipeline-and-visualization)
  - [R directory](#r-directory)
  - [Dependencies](#dependencies)
- [License](#license)
- [Author](#author)

---

## The study

How has the U.S. Virgin Islands' tourism economy changed over 25 years, how did it respond to two major disruptions, and what does recovery look like across visitor activity, accommodation, employment, and economic output?

Tourism is central to the USVI economy, but the measures commonly used to describe its health do not necessarily move together. Visitor arrivals can recover while hotel capacity, employment, and industry output remain depressed. This study brings together approximately 25 years of public data to examine those differences.

The analysis is descriptive rather than causal. It traces changes over time, compares indicators from different sources, and examines the territory's recovery against a common pre-hurricane baseline. It does not estimate the independent effects of either disaster or quantify the contribution of federal recovery spending.

### The Project at a Glance  

[![Methodology infographic showing the data sources, preparation, analytical comparisons, and timeline used to examine tourism and economic recovery in the U.S. Virgin Islands from 2000 to 2025.](figures/publication/trade_winds_methodology_overview.png)](figures/publication/trade_winds_methodology_overview.png)  
_The study brings together tourism, accommodation, employment, and economic data from multiple sources, harmonizes measures with different definitions and coverage, and compares recovery across sectors and islands. The analysis is descriptive, not causal. **Click the infographic to view the full-size image.**_

## Published site

[https://johbry17.github.io/Trade-Winds-and-Headwinds/](https://johbry17.github.io/Trade-Winds-and-Headwinds/)

| Page | Contents |
|---|---|
| [Overview](https://johbry17.github.io/Trade-Winds-and-Headwinds/reports/overview.html) | The central story, principal findings, and their significance |
| [Analysis](https://johbry17.github.io/Trade-Winds-and-Headwinds/reports/analysis.html) | Charts, comparisons, results, and interpretation |
| [Data](https://johbry17.github.io/Trade-Winds-and-Headwinds/reports/data-dictionary.html) | Source inventory, variables, coverage, units, and data-quality qualifications |
| [Methods](https://johbry17.github.io/Trade-Winds-and-Headwinds/reports/methodology.html) | Research design, processing, calculations, assumptions, and limitations |

## Key findings

The indicators describe an uneven recovery rather than a return to the same tourism economy.

| Indicator | Latest observation | Relative to 2016 |
|---|---:|---:|
| Total visitor arrivals | 2024 | 97% |
| Air visitors | 2024 | 112% |
| Cruise passengers | 2024 | 90% |
| Visitor expenditure, nominal | 2024 | 98% |
| Visitor expenditure, real (approx.) | 2024 | 75% |
| Hotel-room inventory | 2024 | 82% |
| Leisure & Hospitality employment | 2025 | 84% |
| Accommodation & Food Services real value added | 2021 | 87% |
| Virgin Islands National Park recreation visits | 2025 | 115% |

*Index values use 2016 = 100. Real visitor expenditure is an approximate estimate adjusted using mainland CPI-U as an inflation proxy, not a USVI-specific price index. Occupancy is reported separately: the USVIBER annual indicator reached 66.3% in 2024, compared with 56.7% in 2016, an increase of 9.6 percentage points. Each indicator has its own coverage and definition; latest observations do not all refer to the same year.*

Several findings stand out:

- **Visitor arrivals nearly recovered, but the mix changed.** Total arrivals reached 97% of their 2016 level in 2024. Air visitors reached 112%, while cruise passengers reached 90%. Cruise traffic was already declining before the 2017 hurricanes.
- **Nominal visitor spending nearly recovered; its real value did not.** Total expenditure reached 98% of its 2016 nominal value in 2024. Adjusted using mainland CPI-U, the approximate real estimate was 75% of baseline.
- **Accommodation capacity remained constrained.** Reported hotel-room inventory stood at 82% of its 2016 level in 2024. Occupancy increased despite the smaller inventory.
- **Employment lagged visitor volume.** The broad Leisure and Hospitality employment measure reached 91% of its 2016 level in 2024, then fell to 84% in 2025. QCEW Accommodation and Food Services employment stood at 90% in 2025.
- **Industry output remained below baseline.** Real Accommodation and Food Services value added stood at 87% of its 2016 level in 2021, the latest available industry observation.
- **Park activity followed a different trajectory.** Virgin Islands National Park recreation visits reached 115% of their 2016 level in 2025. These are estimated recreation visits, not unique visitors or a direct measure of territory-wide tourism.

The comparisons suggest that a return in visitor volume does not necessarily mean a return to the same capacity, employment, or economic structure.

## Selected analysis

The [Analysis page](https://johbry17.github.io/Trade-Winds-and-Headwinds/reports/analysis.html) contains the full set of figures and supporting comparisons. Its principal analytical views include:

1. **Visitor activity:** published arrival measures, visitor expenditure, and National Park Service recreation visits.
2. **Accommodation:** hotel inventory, occupancy measures, and island-level room-nights.
3. **Employment:** monthly and annual Leisure and Hospitality trends, QCEW employment, Census snapshots, and comparisons among employment sources.
4. **Economic output:** real territorial GDP and Accommodation and Food Services value added, with their different coverage and end dates.
5. **Cross-indicator recovery:** a common-year comparison and latest-observation trajectories, with selected indicators independently indexed to 2016 = 100.

## Research design

The unit of analysis is the U.S. Virgin Islands at the territory level. The study combines annual and monthly time series, periodic Economic Census observations, and source-specific indicators covering different parts of the visitor economy.

The principal measures include:

- **Visitor activity:** published USVIBER totals for total visitors, air visitors, and cruise passengers; total visitor expenditure; and NPS recreation visits.
- **Accommodation:** survey-based room inventory, Census guestroom counts, hotel room-nights available and occupied, and occupancy rates.
- **Employment and compensation:** FRED Leisure and Hospitality employment, USVIBER tourism employment, and BLS QCEW employment and wage measures.
- **Economic output:** BEA GDP and Accommodation and Food Services value added, in nominal and chained-dollar terms.

Selected indicators are indexed to 2016, the last full year before the 2017 hurricanes. A separate common-year comparison examines the indicators available in 2021. Each series is indexed independently; no composite recovery score is calculated.

The study does not use the overnight-tourist series. Air visitors and cruise passengers are retained as separate published arrival measures. They should not be interpreted as equivalent measures of visitor duration, spending, or economic contribution.

See [Methods](https://johbry17.github.io/Trade-Winds-and-Headwinds/reports/methodology.html) for the full research design and analytical decisions.

## Figures

**Visitor arrivals, 2000–2024.**  
![USVI air visitors and cruise passengers from 2000 to 2024, with the 2017 hurricanes and 2020 pandemic marked, light theme.](figures/publication/figOV_arrivals_light.png#gh-light-mode-only)  
![USVI air visitors and cruise passengers from 2000 to 2024, with the 2017 hurricanes and 2020 pandemic marked, dark theme.](figures/publication/figOV_arrivals_dark.png#gh-dark-mode-only)  
*Visitor arrivals followed different paths through the two disruptions. By 2024, air arrivals had exceeded their 2016 level, while cruise passengers remained below it.*

**Visitor expenditure, 2000–2024.**  
![USVI visitor expenditure in nominal and approximate real dollars from 2000 to 2024, light theme.](figures/publication/fig02_expenditure_light.png#gh-light-mode-only)  
![USVI visitor expenditure in nominal and approximate real dollars from 2000 to 2024, dark theme.](figures/publication/fig02_expenditure_dark.png#gh-dark-mode-only)  
*Nominal visitor expenditure nearly returned to its 2016 level. The approximate inflation-adjusted estimate remained substantially lower; mainland CPI-U is used as a proxy, not a USVI-specific price index.*

**Hotel room-nights by island group, 2016–2024.**  
![Hotel room-nights available and occupied on St. Thomas–St. John and St. Croix, indexed to 2016, light theme.](figures/publication/fig05_island_hotel_light.png#gh-light-mode-only)  
![Hotel room-nights available and occupied on St. Thomas–St. John and St. Croix, indexed to 2016, dark theme.](figures/publication/fig05_island_hotel_dark.png#gh-dark-mode-only)  
*By 2024, available room-nights had reached 75% of their 2016 level on St. Thomas–St. John, compared with 95% on St. Croix. Occupied room-nights had reached 81% and 101%, respectively.*

**Employment trends across data sources.**  
![Comparison of USVI employment trends from multiple sources, indexed to 2016, light theme.](figures/publication/fig07a_employment_sources_light.png#gh-light-mode-only)  
![Comparison of USVI employment trends from multiple sources, indexed to 2016, dark theme.](figures/publication/fig07a_employment_sources_dark.png#gh-dark-mode-only)  
*Employment sources cover different industries and worker populations, but their indexed trends help show the scale and persistence of the post-hurricane shortfall.*

**The recovery, across indicators.**  
![Seven USVI visitor-economy series indexed independently to their 2016 levels, including nominal and real visitor expenditure, light theme.](figures/publication/fig10_recovery_light.png#gh-light-mode-only)  
![Seven USVI visitor-economy series indexed independently to their 2016 levels, including nominal and real visitor expenditure, dark theme.](figures/publication/fig10_recovery_dark.png#gh-dark-mode-only)  
*There is no single recovery curve. The comparison includes air arrivals, cruise passengers, nominal and approximate real visitor expenditure, hotel rooms, Leisure and Hospitality employment, and Accommodation and Food Services real value added. The two expenditure series are alternative treatments of the same underlying measure, not independent indicators. Latest observations do not all refer to the same year.*

## Data sources

The study draws primarily on public data from the following providers:

| Source | Data |
|---|---|
| [USVI Bureau of Economic Research](https://usviber.org/) | Tourism indicators, visitor arrivals, accommodation inventory, hotel statistics, and tourism employment |
| [Federal Reserve Economic Data](https://fred.stlouisfed.org/) | Monthly USVI Leisure and Hospitality employment and mainland CPI-U |
| [Bureau of Labor Statistics](https://www.bls.gov/cew/) | Quarterly Census of Employment and Wages: employment, establishments, payroll, and wages |
| [U.S. Census Bureau](https://www.census.gov/programs-surveys/economic-census.html) | Economic Census industry and accommodation statistics |
| [Bureau of Economic Analysis](https://www.bea.gov/data/gdp/gdp-us-virgin-islands-usvi) | Territorial GDP and industry value added |
| [National Park Service IRMA](https://irma.nps.gov/Stats/) | Annual and monthly recreation visitation |
| [World Bank](https://databank.worldbank.org/source/world-development-indicators) | International arrivals and tourism receipts, used as supplementary evidence |

Source coverage varies. USVIBER provides the principal visitor series; FRED employment begins in 1990; BEA GDP data extend through 2022, while industry value added ends in 2021. The Economic Census provides periodic snapshots rather than annual observations.

The [Data page](https://johbry17.github.io/Trade-Winds-and-Headwinds/reports/data-dictionary.html) documents individual sources, coverage, units, and known qualifications.

## Data quality and limitations

Several source characteristics shape what can be concluded:

- **Visitor statistics:** USVIBER publications contain historical revisions and occasional inconsistencies among published totals and their components. Published totals are retained rather than reconstructed from components.
- **Employment:** FRED Leisure and Hospitality includes Arts, Entertainment, and Recreation as well as Accommodation and Food Services. QCEW and Census measures cover different populations and reference periods. These series are not interchangeable.
- **Accommodation:** USVIBER survey inventory and Census Economic Census guestroom counts have different coverage. The 2017 Census guestroom count is a post-hurricane observation, not a pre-hurricane benchmark.
- **Hotel statistics:** extracted reports contain missing years, revisions, and partial 2025 observations. Published occupancy and occupancy calculated from room-nights are retained as distinct measures.
- **Inflation:** mainland CPI-U is used as a proxy to express visitor expenditure in approximate 2016 dollars. It is not a USVI-specific price index. The available USVI CPI series ends in 2021 and contains an unresolved discontinuity.
- **Economic output:** Accommodation and Food Services value added is not tourism GDP. It includes resident activity and excludes tourism-related activity recorded in other industries.
- **Park visitation:** NPS counts estimated recreation visits, not unique people. VIIS estimates use different methods across 2003–2021 and 2022–2025; 2026 is excluded from long-term comparisons following a major methodology change.
- **Causality:** the study identifies temporal patterns and differences across indicators. It does not isolate the causal effects of hurricanes, COVID-19, reconstruction spending, or structural changes in the tourism industry.

Missing observations are not interpolated or treated as zero. Full details are recorded in the [Methods](https://johbry17.github.io/Trade-Winds-and-Headwinds/reports/methodology.html) and [Data](https://johbry17.github.io/Trade-Winds-and-Headwinds/reports/data-dictionary.html) pages.

## Repository and reproducibility

The repository contains the source data, processing modules, analysis notebooks, R visualization scripts, and Quarto publication.

```text
Trade-Winds-and-Headwinds/
├── README.md
├── LICENSE.md
├── LICENSE-CODE.md
├── requirements.txt
├── _quarto.yml
│
├── archive/
├── data/
│   ├── raw/                    # Original source files
│   ├── interim/                # Intermediate analytical data
│   └── processed/              # Derived datasets
│
├── src/
│   ├── charts.py               # Reusable Plotly chart functions
│   ├── acquisition.py           # Source provenance and acquisition helpers
│   ├── cleaning.py              # Data loading and preparation
│   ├── hotel_extraction.py      # Hotel report extraction and assembly
│   ├── validation.py            # Validation checks and data-quality log
│   └── export_report_data.py    # Generates processed report-data CSVs
│
├── notebooks/                  # Data audit and analysis notebooks
│
├── R/                          # Publication chart scripts
│   ├── palette.R
│   ├── theme_trade_winds.R
│   ├── annotations.R
│   ├── scales.R
│   ├── plot_visitors.R
│   ├── plot_accommodation.R
│   ├── plot_employment.R
│   ├── plot_economy.R
│   ├── plot_recovery.R
│   ├── plot_overview.R
│   └── render_all.R
│
├── figures/
│   └── publication/             # Publication figures
│
├── reports/                    # Quarto pages, supporting CSS and JS
└── docs/                       # Rendered Quarto website
```

### Environment

The project uses Python 3.10, with dependencies listed in `requirements.txt`, and [Quarto](https://quarto.org/docs/get-started/) for publication.

Create and activate the project environment, then install the Python dependencies:

```bash
conda create -n dev python=3.10
conda activate dev
pip install -r requirements.txt
```

### Analysis workflow

1. **Inspect the data.** Review the source inventory and validation log in `src/acquisition.py` and `src/validation.py`.
2. **Prepare the data.** Use the source-specific loaders and cleaning functions in `src/cleaning.py`. Original source files are retained under `data/raw/`.
3. **Run the analysis.** The notebooks in `notebooks/` document data validation, exploratory analysis, and recovery comparisons. Run them in their numbered order where applicable.
4. **Generate publication figures.** Run the R figure-generation script from the project root.
5. **Render the publication.** Quarto renders the four research pages listed in `_quarto.yml` to `docs/`.

Preview the site locally:

```bash
quarto preview
```

Render the site:

```bash
quarto render
```

### Data pipeline and visualization

The publication uses a three-stage pipeline.

**Stage 1 — Python: Data export**

Run from the project root to generate curated report-ready CSVs in `data/processed/`:

```bash
python src/export_report_data.py
```

This imports source loaders from `src/cleaning.py`, applies analytical transformations, validates key values against known figures, and writes the processed datasets used by the publication. Raw files and interim notebook exports are not modified.

**Stage 2 — R: Figure generation**

Requires R 4.4+ with the following packages: `ggplot2`, `dplyr`, `readr`, `tidyr`, `scales`, `patchwork`, and `ragg`.

```bash
Rscript R/render_all.R
```

This reads from `data/processed/` and writes publication PNGs in light and dark variants to `figures/publication/`.

**Stage 3 — Quarto: Site rendering**

```bash
quarto render
```

The reports in `reports/` reference static PNGs from `figures/publication/` and use `.light-content` / `.dark-content` CSS classes, defined in `reports/themes/_base.scss`, to switch between variants.

### R directory

| File | Purpose |
|---|---|
| `R/palette.R` | Semantic color palettes for light and dark themes |
| `R/theme_trade_winds.R` | ggplot2 theme (`theme_tw()`) |
| `R/annotations.R` | Shock annotations, benchmarks, and source notes |
| `R/scales.R` | Named color-scale helpers |
| `R/plot_visitors.R` | Analysis figures: arrivals and visitor expenditure, NPS park visits |
| `R/plot_accommodation.R` | Analysis figures: capacity, occupancy, and island hotel room-nights |
| `R/plot_employment.R` | Analysis figures: FRED employment and employment comparisons |
| `R/plot_economy.R` | Analysis figures: GDP, A&F value added, and industry share |
| `R/plot_recovery.R` | Analysis figures: common-year and latest-observation recovery comparisons |
| `R/plot_overview.R` | Overview figures: arrivals, expenditure, historical trajectories, and latest observations |
| `R/render_all.R` | Orchestrator that sources the chart modules and renders the publication figures |

### Dependencies

The principal Python packages are:

- **Data handling:** pandas, NumPy
- **Visualization:** Plotly, Kaleido
- **Statistical analysis:** SciPy, statsmodels
- **File processing:** openpyxl, pdfplumber
- **Notebook environment:** Jupyter, nbformat, ipykernel
- **Utilities:** python-dateutil, tqdm

See `requirements.txt` for package versions and minimum requirements.

---

## License

Original written content, documentation, and visualizations are licensed under [CC BY 4.0](LICENSE.md). Source code is licensed separately under the [MIT License](LICENSE-CODE.md).

Third-party data and materials remain subject to their respective licenses and terms of use. The licenses for original project materials do not grant additional rights to third-party datasets, photographs, or other assets.

## Author

**Bryan Johns** · December 2026  
[bryan.johns@informedwanderer.com](mailto:bryan.johns@informedwanderer.com) | [LinkedIn](https://www.linkedin.com/in/b-johns/) | [GitHub](https://github.com/johbry17) | [Portfolio](https://informedwanderer.com)  
— Fluent in Data. Fluent in Human.