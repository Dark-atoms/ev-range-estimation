# EV range estimation

<img src="docs/range.svg" alt="Animation: points for 194 electric cars show range growing with battery capacity. A line is fitted for mild and for cold weather, and a 77 kWh car is estimated to go 408 km in mild weather and 304 km in cold weather." width="100%">

How far can an electric car go, judging only by its specifications? This MATLAB project fits straight lines between the driving range of 194 electric cars and their battery capacity, acceleration, top speed and gross weight. It does this for city, highway and combined driving, in cold and in mild weather.

## Results

Combined city and highway range:

| Specification | r, cold | r, mild | Typical error, cold | Typical error, mild |
|---|---|---|---|---|
| Battery capacity | 0.88 | 0.85 | 41 km | 62 km |
| Acceleration time, 0 to 100 km/h | −0.71 | −0.71 | 60 km | 82 km |
| Top speed | 0.71 | 0.70 | 60 km | 83 km |
| Gross vehicle weight | 0.29 | 0.25 | 81 km | 113 km |

r is the correlation coefficient, and the typical error is the root mean square error of the fitted line. All 24 fits are in [results.csv](results.csv).

- **Battery capacity is the best single guide.** In mild weather, range ≈ 4.93 × capacity + 28 km. In cold weather, range ≈ 3.69 × capacity + 20 km, with capacity in kWh.
- **Cold weather costs about a quarter of the range**, averaged over all the cars.
- **Quicker cars go further.** The correlation is negative because a longer 0 to 100 km/h time goes with a shorter range. Quick cars also tend to have large batteries.
- **Weight says little on its own.** Heavy cars often have large batteries, but the 14 passenger vans here with 50 kWh batteries have a gross weight of 2,900 kg or more and go only about 200 km in mild weather.

![Battery capacity against range in six driving conditions, with both regression lines](docs/battery-capacity.png)

The other plots are [acceleration](docs/acceleration.png), [top speed](docs/top-speed.png) and [gross weight](docs/gross-weight.png).

## Method

For each specification x and range y, the script solves the normal equations for y = a + bx:

```math
\begin{bmatrix} N & \sum x \\ \sum x & \sum x^2 \end{bmatrix}
\begin{bmatrix} a \\ b \end{bmatrix} =
\begin{bmatrix} \sum y \\ \sum xy \end{bmatrix}
```

It then fits the reverse line, x = c + dy, the same way. The correlation coefficient follows from the two slopes, r = ±√(bd), with the sign of b. The closer the two lines are to each other, the stronger the relationship.

## Run it

You need MATLAB, with no extra toolboxes, and a data file. The data is not included; [data/README.md](data/README.md) lists the columns the script needs. Then run this from the repository folder:

```matlab
ev_range_regression
```

It prints every fit, writes `results.csv` and saves the plots in `docs/`.

## Limits

- Each fit uses one specification at a time, so it can't separate effects that go together, such as battery size and weight.
- The errors are measured on the same cars the lines were fitted to. Expect somewhat larger errors for new cars.
- Driving style, terrain and speed are not in the data.

## Authors

Subhrojyoti Mandal and Mehedi Hasan, for EE 3122, Sessional on Numerical Methods and Statistics, Department of Electrical and Electronic Engineering, Khulna University of Engineering & Technology.

Data: [EV Database](https://ev-database.org/). The code is under the [MIT License](LICENSE).
