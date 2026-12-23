# Data

The script reads `data/evdataset01.csv`: 194 electric cars from 34 makes, one row per car. The data comes from [EV Database](https://ev-database.org/), accessed on 13 April 2024.

The file is not in this repository, because EV Database asks for permission before its data is republished. Their conditions are on their [data services page](https://ev-database.org/data-services-api).

To run the script with your own table, save it under that name with these column headings:

| Column | Unit |
|---|---|
| `City - Cold Weather` | km |
| `Highway - Cold Weather` | km |
| `Combined - Cold Weather` | km |
| `City - Mild Weather` | km |
| `Highway - Mild Weather` | km |
| `Combined - Mild Weather` | km |
| `Acceleration 0 - 100 km/h` | s |
| `Top Speed` | km/h |
| `Battery Capacity` | kWh |
| `Gross Vehicle Weight (GVWR)` | kg |

Other columns are ignored.
