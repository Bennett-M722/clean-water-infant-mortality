# Clean water access and infant mortality

[Read the paper (PDF)](paper.pdf) · [View the Stata analysis](code/Analysis.do)

Does the relationship between basic drinking water access and infant mortality vary with national income and electricity access? Our group used World Bank country-year data and Stata to estimate regression models with interaction terms. We also compared the relationship at the 25th, 50th and 75th percentiles of infant mortality.

I led the Stata programming, cleaned the cross-country data, estimated the models and contributed to the interpretation and writing.

Bennett Mislock · Group 13 · University of Virginia, ECON 3720

The [Stata files](code) run from the project folder. Run `Processing.do` first, followed by `Construction.do` and `Analysis.do`. They use the `estout` and `outreg2` packages. The [regression tables](results) are included.
