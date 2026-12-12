# Dataset card: RW Police data 2013 (Kigali road traffic crashes)

## Source
- **Title:** RW Police data 2013
- **Authors:** Patel, A., Krebs, E., Andrade, L., Rulisa, S., Vissoci, J. R. N., & Staton, C. A.
- **Link:** https://figshare.com/articles/New_draft_item/2058630 (version 4, posted 2016-06-30)
- **Related paper:** https://doi.org/10.1186/s12889-016-3359-4
- **Licence:** {{confirm on the figshare page}}. The figshare page I could read shows no licence, and the TUMI mirror lists "no licence provided". Check the page yourself and write exactly what it says.
- **Date collected:** {{date you downloaded the file}}

## File
- **File name:** `data/raw/hotspot_epi_rwanda_data_cleaned.csv` (stored exactly as downloaded, never edited)
- **Format:** CSV, comma separated, header row
- **Size:** 171,527 bytes (about 167.5 KiB)
- **Records:** 2,588 data rows (meets the 500-record minimum), 12 columns
- **What one record represents:** one road traffic crash reported to Kigali Traffic Police in 2013, described by its circumstances (time band, road and weather conditions, the vehicles involved, crash type, outcome) and by the gender and age of the person recorded.

## Columns in the raw file
`outcome`, `day_crash`, `hour_crash`, `road_type`, `road_condition`, `weather_condition`, `visibility`, `type_vehicle`, `type_vehicle2`, `gender`, `crash_type`, `age`

**Not in the file:** crash date, location, district and coordinates. The figshare description mentions geospatial coordinates, but this cleaned file has none.

## Personal data
No names, phone numbers or ID numbers. Only `gender` and `age` describe a person, and neither identifies anyone.

## Quality check (counts, nothing fixed yet)

| Check | Count |
|---|---|
| Total records | 2,588 |
| Exact duplicate rows (second and later copies) | 58 (116 rows are involved in a duplicate pair or group) |
| Completely empty rows | 1 |
| Rows with 6 or more of the 12 fields missing | 17 |
| Missing `outcome` | 54 |
| Missing `day_crash` | 12 |
| Missing `hour_crash` | 9 |
| Missing `road_type` | 117 |
| Missing `road_condition` | 533 |
| Missing `weather_condition` | 700 |
| Missing `visibility` | 333 |
| Missing `type_vehicle` | 30 |
| Missing `type_vehicle2` | 338 |
| Missing `gender` | 80 |
| Missing `crash_type` | 27 |
| Missing `age` | 115 |
| Impossible ages (above 100; maximum is 139.5) | 3 |
| Ages stored with decimals (for example 27.822222) | 2,466 |
| Whole-number codes stored as decimals (`outcome`, `day_crash`, `visibility`, for example 5.0) | 3 columns |
| Unlabelled numeric codes (`outcome` 0/1, `day_crash` 1 to 7, `visibility` 1 to 3) | 3 columns |
| Rows where `type_vehicle` equals `type_vehicle2` | 742 |
| Spelling variants in the text columns | 0 found |

### Distinct values (for reference)
- `hour_crash`: Day (1,268), Night (930), Dawn (382)
- `road_type`: Asphalt (2,364), Soil (108)
- `road_condition`: Dry (1,964), Wet or Damaged (92)
- `weather_condition`: Clear (1,814), Unclear (75)
- `type_vehicle`: car, truck, bus, motorcycle, bicycle, pedestrian
- `type_vehicle2`: car, motorcycle, truck, pedestrian, bus, bicycle
- `crash_type`: collision (2,508), runover (54)
- `gender`: male (2,375), female (134)
- `outcome`: 0 (2,066), 1 (469)

## To confirm in the source paper
The meaning of `outcome` (0 and 1), `visibility` (1, 2, 3) and `day_crash` (1 to 7), and whether `gender` and `age` describe the driver or the victim.

## Cleaning checklist for Phase IV
Remove or flag the 58 duplicates and the empty row; decide how to handle the 3 impossible ages; convert coded decimals to whole numbers; round or keep ages as whole years; label the numeric codes in lookup tables; handle missing values with NULL where allowed.
