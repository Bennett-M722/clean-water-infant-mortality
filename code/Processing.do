/* Group number 13, Date Created 2/26/26 */
/* Bennett Mislock, Jeremy Lee, Josiah Swain, Lillian Buchanan, Philip Wolfe */
/* The purpose of this file, processing.do, is to upload our data from the excel sheet and rename the variables. More data cleaning will take part in the construction.do file, which is the next stata file that should be used. */

* Run from the repository folder.

/* Import data */
import excel "data/world-development-indicators.xlsx", firstrow clear

*We needed to rename some of the variables in the spreadsheet so that Stata could recognize them. We rename the Country Name, Time, and Country Code columns into names that are shorter and more intuitive.*
rename CountryName country
rename Time year
rename CountryCode code

*The next step is to rename all of the variables in Stata to be more concise and easier to use.*

rename Literacyratea~o litfem
rename Mortalityra~100 imr
rename Mortalityrate~r mlamr
rename Mortalityrate~p fmlamr
rename GDPcurrentUSN~C GDP0
rename GDPgrowthannu~K GDP1
rename GDPpercapitac~Y GDPcap
rename GDPpercapitag~l GDP2
rename Carbondioxide~s CO2
rename Accesstoelect~u electacc
rename Birthsattende~t brthsatt
rename Currenthealth~f chex
rename Domesticgener~l domi0
rename R Domi1
rename Domesticpriva~t Domi2
rename Externalhealt~o EHE
rename Externalhealt~r exthlth
rename Outofpocketex~a OOPP
rename Outofpocketex~f OOPE
rename Peoplewithbas~a hndwsh
rename Peopleusingat~n wtr
rename Educationalat~t primfed
rename AA postsfed
rename AB fmleduc

*Finally, this saves the data file under the .dta format for the construction file to take over the next part of the process.
save "data/base.dta", replace
