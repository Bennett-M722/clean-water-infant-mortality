* Group number 13
* Bennett Mislock, Jeremy Lee, Josiah Swain, Lillian Buchanan, Philip Wolfe
* Analysis do file
/* The purpose of this file, analysis.do, is to use our analysis.dta file, created using the construction.do, to run regressions using our variables of interest. We also create tables which we use in our final paper*/


*The following are our regression outputs.
use "data/analysis.dta", clear

*The following code runs the original and interaction term regressions and then outputs them into Figure 1 of our paper. 
*First rename vairables to match data and methods section

label variable lnimr "Log(Mortality rate, infant (per 1,000 births))"
label variable wtr "Access to at least basic drinking water services (%)"
label variable lnGDPcap "Log(GDP per capita)"
label variable wtrlnGDP "Water access x Log(GDP per capita)"
label variable electacc "Access to electricity(%)"
label variable wtrelect "Water access x Electricity access"
label variable chex "Current Health Expenditure (% of GDP)"
label variable lnfmlamr "Log(Mortality rate, adult, female (per 1,000))"
label variable lnmlamr "Log( Mortality rate, adult, male (per 1,000))"
label variable CO2 "Total CO2 emissions (megatons)"
label variable exthlth "External Health Expenditure (Current US dollars)"

* Column 1: Base model without interaction terms
reg lnimr wtr lnGDPcap electacc chex lnfmlamr lnmlamr CO2 exthlth
outreg2 using "results/ModelComparison.doc", replace word label dec(3) ctitle("Base Model") ///
    addnote("Standard errors in parentheses.", "*** p<0.01, ** p<0.05, * p<0.1")

* Column 2: Full model with interaction terms
reg lnimr wtr lnGDPcap wtrlnGDP electacc wtrelect chex lnfmlamr lnmlamr CO2 exthlth
outreg2 using "results/ModelComparison.doc", append word label dec(3) ctitle("With Interactions")

 
*We now consider the possibility that the impact of access to at least basic drinking water on IMR may depend on the quantile of the IMR.
*To test this we run a quantile regression.

sqreg lnimr wtr lnGDPcap wtrlnGDP electacc wtrelect chex lnfmlamr lnmlamr CO2 exthlth, q(0.25 0.5 0.75) reps(100)

*We test for statistical significance of the quantile differences by testing the null hypothesis that the interaction terms are the same at the 25th and 75th percentile of IMR

test [q25]wtrlnGDP= [q75]wtrlnGDP

*We now construct a linear combination to find the marginal effect of water for the mean values of logged GDP per capita and electricity access

sum lnGDPcap
sum electacc



lincom [q25]wtr + 8.88*[q25]wtrlnGDP +84.34*[q25]wtrelect

lincom [q50]wtr + 8.88*[q50]wtrlnGDP + 84.34*[q50]wtrelect

lincom [q75]wtr + 8.88*[q75]wtrlnGDP + 84.34*[q75]wtrelect


 
*The following runs an identical regression to the sqreg above, but in a format that more easily creates a table for the quantile regression and calculates the marginal effect of water for each quantile at mean values of lnGDP and electacc
*This will yield the second table, Figure 2.

*create a table of marginal effect

* 1. Calculate and store the means for interaction variables
quietly summarize lnGDPcap
local mean_gdp = r(mean)

quietly summarize electacc
local mean_elect = r(mean)


* Column 1: Baseline OLS

reg lnimr wtr lnGDPcap wtrlnGDP electacc wtrelect CO2 lnfmlamr lnmlamr chex exthlth
* Calculate the effect for standard OLS
lincom wtr + (wtrlnGDP * `mean_gdp') + (wtrelect * `mean_elect')
local me_ols = r(estimate)
local se_ols = r(se)

* Start the Excel file (using 'replace')
outreg2 using "results/Quantile_MarginalEffects.doc", replace word label dec(3) ctitle("OLS Baseline") ///
    addstat("Marginal Effect of Water", `me_ols', "Marginal Effect SE", `se_ols') ///
    addnote("Marginal effects evaluated at the sample means of log(GDP per capita) and electricity access.")

* Column 2: 25th Percentile

qreg lnimr wtr lnGDPcap wtrlnGDP electacc wtrelect CO2 lnfmlamr lnmlamr chex exthlth, q(0.25)
lincom wtr + (wtrlnGDP * `mean_gdp') + (wtrelect * `mean_elect')
local me_25 = r(estimate)
local se_25 = r(se)

outreg2 using "results/Quantile_MarginalEffects.doc", append word label dec(3) ctitle("25th Percentile") ///
    addstat("Marginal Effect of Water", `me_25', "Marginal Effect SE", `se_25')


* Column 3: Median (50th Percentile)

qreg lnimr wtr lnGDPcap wtrlnGDP electacc wtrelect CO2 lnfmlamr lnmlamr chex exthlth, q(0.50)
lincom wtr + (wtrlnGDP * `mean_gdp') + (wtrelect * `mean_elect')
local me_50 = r(estimate)
local se_50 = r(se)

outreg2 using "results/Quantile_MarginalEffects.doc", append word label dec(3) ctitle("Median (50th)") ///
    addstat("Marginal Effect of Water", `me_50', "Marginal Effect SE", `se_50')


* Column 4: 75th Percentile

qreg lnimr wtr lnGDPcap wtrlnGDP electacc wtrelect CO2 lnfmlamr lnmlamr chex exthlth, q(0.75)
lincom wtr + (wtrlnGDP * `mean_gdp') + (wtrelect * `mean_elect')
local me_75 = r(estimate)
local se_75 = r(se)

outreg2 using "results/Quantile_MarginalEffects.doc", append word label dec(3) ctitle("75th Percentile") ///
    addstat("Marginal Effect of Water", `me_75', "Marginal Effect SE", `se_75')
