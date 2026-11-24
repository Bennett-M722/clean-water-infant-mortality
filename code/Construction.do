* Group number 13
* Bennett Mislock, Jeremy Lee, Josiah Swain, Lillian Buchanan, Philip Wolfe
* Data Construction do file
/* The purpose of this file, consttuction.do, is to use our base.dta file, created using the processing.do, to clean our data and generate new variables. */

* Load dataset

use "data/base.dta", clear

* First we create a panel identifier
* Convert string country code (e.g., "USA", "CHN") into numeric ID
* required for xtset
encode code, gen(country_id)

* Declare panel structure: country-year data
xtset country_id year

* Clean dataset: drop unused variables
drop litfem GDP0 GDP1 GDP2 domi0 Domi1 Domi2 EHE OOPP OOPE ///
     primfed postsfed brthsatt hndwsh fmleduc

* Convert string numeric variables to numeric format
destring imr wtr CO2 electacc fmlamr mlamr GDPcap chex exthlth, replace force


* Generate logs and interaction terms
gen lnGDPcap = log(GDPcap)
gen wtrlnGDP = wtr * lnGDPcap
gen wtrelect = wtr * electacc

gen lnimr = log(imr)
gen lnfmlamr = log(fmlamr)
gen lnmlamr = log(mlamr)


* Install estout package (which will be used for tables in our paper)
ssc install estout, replace

* Summary statistics table
estpost summarize lnimr wtr CO2 electacc lnfmlamr lnmlamr ///
    chex exthlth lnGDPcap wtrlnGDP wtrelect

esttab ., cells("mean sd min max") label replace


* Save final dataset
save "data/analysis.dta", replace
