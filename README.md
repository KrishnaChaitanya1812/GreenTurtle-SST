# Mapping Green Turtle Occurrences: Exploring Environmental Conditions Across the Great Barrier Reef

**MB5370 – Techniques in Marine Science 1**  
James Cook University | 2026  
Krishna Chaitanya Arugonda

## Project Overview

This independent research project explores sea surface temperature (SST) conditions associated with green turtle (*Chelonia mydas*) occurrences across northeastern Australia between 2004 and 2025.

The project combines ecological data analysis in R with environmental data extraction and spatial visualisation in Google Earth Engine.

## Research Objectives

- Examine the spatial distribution of green turtle occurrence records.
- Extract sea surface temperature values associated with turtle occurrences.
- Explore temperature distributions and temporal patterns.
- Apply the analytical and programming skills developed throughout MB5370.

## Data Sources

| Dataset | Source |
|---|---|
| Green turtle occurrence records | Ocean Biodiversity Information System (OBIS) |
| Sea surface temperature | NOAA OISST v2.1 |
| Study period | 2004–2025 |
| Study region | Northeastern Australia and the Great Barrier Reef |

## Analytical Workflow

1. Retrieve green turtle occurrence records from OBIS using R.
2. Clean and filter occurrence records.
3. Remove duplicate and unsuitable observations.
4. Apply spatial and temporal filters.
5. Extract corresponding daily SST values using Google Earth Engine.
6. Summarise and visualise environmental conditions in R.

## Key Findings

| Metric | Result |
|---|---:|
| Cleaned occurrence records | 1,609 |
| Records successfully matched with SST | 1,432 |
| Mean SST | 25.72 °C |
| Median SST | 25.92 °C |

These results describe the environmental conditions associated with recorded green turtle occurrences rather than establishing their preferred thermal habitat.

## Results and Visualisations

### Spatial Distribution of Green Turtle Occurrences

![Green turtle occurrence map](figures/Turtle_Occurrence_Map.jpg)

### Sea Surface Temperature Distribution

![SST distribution](figures/Figure_1_Turtle_SST_Histogram.png)

### SST at Green Turtle Occurrence Locations

![SST at turtle locations](figures/SST_at_Turtle_Locations.png)

### Monthly Mean Sea Surface Temperature

![Monthly mean SST](figures/Monthly_Mean_SST.png)

### Annual Mean Sea Surface Temperature

![Annual mean SST](figures/Annual_Mean_SST.png)

### Monthly Distribution of SST-Matched Records

![Monthly matched records](figures/SST_Matched_Records_by_Month.png)


## Repository Contents

| File or folder | Description |
|---|---|
| `01_Turtle_Data.R` | Occurrence data retrieval, cleaning and filtering |
| `02_Turtle_SST_Visualisations.R` | SST analysis and visualisation |
| `03_GEE_Turtle_SST.js` | Google Earth Engine analysis |
| `figures/` | Exported research visualisations |
| `outputs/` | Monthly SST summary |
| `MB5370_Turtle_Analysis.Rproj` | RStudio project file |

## Tools and Technologies

- R and RStudio
- Google Earth Engine
- JavaScript
- OBIS and the robis R package
- Git and GitHub

## Limitations

Occurrence records may be influenced by uneven sampling effort, spatial bias and differences in reporting intensity. The spatial resolution of the SST dataset may also limit the representation of local environmental conditions.

The analysis is descriptive and does not establish a causal relationship between temperature and green turtle distribution.

## Reproducibility

The analytical scripts and selected outputs are provided in this repository. Individual occurrence datasets are not included pending verification of their redistribution conditions.

Reproducing the complete analysis may require downloading the original datasets, configuring Google Earth Engine assets and adjusting local file paths.

## Data Sources and Acknowledgements

- [Ocean Biodiversity Information System](https://obis.org/)
- [NOAA Optimum Interpolation Sea Surface Temperature](https://www.ncei.noaa.gov/products/optimum-interpolation-sst)
- [Google Earth Engine](https://earthengine.google.com/)

This project was developed as part of MB5370 – Techniques in Marine Science 1 at James Cook University.

## Academic ePortfolio

[View my MB5370 ePortfolio](https://sites.google.com/view/krishna-arugonda-mb5370/home)

---

*Master of Marine Biology | James Cook University, Australia*