
*=========================================================
* NFHS-5 CHILD HEALTH ANALYTICAL TABLE
* WITH ALL TABLE 9.2 INDICATORS
*=========================================================

clear all
set more off

*---------------------------------------------------------
* STEP 1: SET DIRECTORY
*---------------------------------------------------------

cd "C:\Users\goyal\Downloads\NFHS5_ChildHealth\Raw_Data"

*---------------------------------------------------------
* STEP 2: OPEN KR FILE
*---------------------------------------------------------

use "IAKR7EFL.DTA", clear

*---------------------------------------------------------
* STEP 3: KEEP REQUIRED VARIABLES
*---------------------------------------------------------

keep v001 v002 v003 v005  v024 v025 sdist v106 v130 v131 v190 v012 v463a bord bidx b19 m18 m19 

    
     
     
     
     
*---------------------------------------------------------
* STEP 4: CREATE WEIGHT VARIABLE
*---------------------------------------------------------

gen wt = v005/1000000

*---------------------------------------------------------
* STEP 5: RENAME VARIABLES
*---------------------------------------------------------

rename v024 state
rename v025 residence
rename v106 schooling
rename v130 religion
rename v131 caste_tribe
rename v190 wealth_quintile
rename v001 cluster
rename v002 household
rename v003 respondent_line
rename bord birth_order
rename bidx child_index
rename m18 birth_size
rename m19 birth_weight

*---------------------------------------------------------
* STEP 6: CREATE MOTHER AGE AT BIRTH
*---------------------------------------------------------

gen mother_age_birth = v012 - (b19/12)

*---------------------------------------------------------
* STEP 7: CREATE MOTHER AGE GROUPS
*---------------------------------------------------------

gen mage_grp = .

replace mage_grp = 1 if mother_age_birth <20
replace mage_grp = 2 if inrange(mother_age_birth,20,24)
replace mage_grp = 3 if inrange(mother_age_birth,25,29)
replace mage_grp = 4 if inrange(mother_age_birth,30,34)
replace mage_grp = 5 if mother_age_birth >=35

label define mage_lbl 1 "<20" 2 "20-24" 3 "25-29" 4 "30-34" 5 "35+"






label values mage_grp mage_lbl

*---------------------------------------------------------
* STEP 8: CREATE BIRTH ORDER GROUPS
*---------------------------------------------------------

gen birth_order_grp = .

replace birth_order_grp = 1 if birth_order == 1
replace birth_order_grp = 2 if birth_order >=2 & birth_order <=3
replace birth_order_grp = 3 if birth_order >=4

label define bord_lbl 1 "1" 2 "2-3" 3 "4+"




label values birth_order_grp bord_lbl

*---------------------------------------------------------
* STEP 9: CREATE SMOKING INDICATOR
*---------------------------------------------------------

gen smoking = 0

replace smoking = 1 if v463a > 0 & v463a != .

label define smoke_lbl 0 "Non-Smoker" 1 "Smoker" 



label values smoking smoke_lbl

*---------------------------------------------------------
* STEP 10: CREATE TABLE 9.2 INDICATORS
*---------------------------------------------------------

gen very_large = (birth_size == 1)

gen larger_avg = (birth_size == 2)

gen average_size = (birth_size == 3)

gen smaller_avg = (birth_size == 4)

gen very_small = (birth_size == 5)

gen reported_bw = 0
replace reported_bw = 1 if birth_weight != .

gen lbw = .

replace lbw = 1 if birth_weight < 2500 & birth_weight != .
replace lbw = 0 if birth_weight >= 2500 & birth_weight != .

*---------------------------------------------------------
* STEP 11: CREATE UNIQUE IDS
*---------------------------------------------------------

egen district_uid = group(state sdist)

egen household_uid = group(cluster household)

egen mother_uid = group(cluster household respondent_line)

*---------------------------------------------------------
* STEP 12: ORDER VARIABLES
*---------------------------------------------------------

order state sdist district_uid cluster household household_uid respondent_line mother_uid child_index birth_order birth_order_grp birth_weight lbw birth_size reported_bw mother_age_birth mage_grp residence schooling religion caste_tribe wealth_quintile smoking wt

*---------------------------------------------------------
* STEP 13: SAVE CHILD-LEVEL MASTER DATASET
*---------------------------------------------------------

save "NFHS5_Child_Master_Dataset.dta", replace

export delimited using "NFHS5_Child_Master_Dataset.csv", replace

*---------------------------------------------------------
* STEP 14: CREATE FINAL ANALYTICAL TABLE
*---------------------------------------------------------

preserve

collapse (mean) very_large larger_avg average_size smaller_avg very_small reported_bw lbw (count) total_births = lbw [pw=wt], by(state sdist mage_grp birth_order_grp residence schooling religion caste_tribe wealth_quintile smoking)

*---------------------------------------------------------
* STEP 15: CONVERT TO PERCENTAGES
*---------------------------------------------------------

replace very_large = very_large*100

replace larger_avg = larger_avg*100

replace average_size = average_size*100

replace smaller_avg = smaller_avg*100

replace very_small = very_small*100

replace reported_bw = reported_bw*100

replace lbw = lbw*100

*---------------------------------------------------------
* STEP 16: RENAME FINAL VARIABLES
*---------------------------------------------------------

rename very_large pct_very_large

rename larger_avg pct_larger_than_average

rename average_size pct_average_size

rename smaller_avg pct_smaller_than_average

rename very_small pct_very_small

rename reported_bw pct_reported_birth_weight

rename lbw pct_low_birth_weight

*---------------------------------------------------------
* STEP 17: SAVE FINAL ANALYTICAL TABLE
*---------------------------------------------------------

save "NFHS5_LBW_Analytical_Table.dta", replace

export delimited using "NFHS5_LBW_Analytical_Table.csv", replace

restore

*---------------------------------------------------------
* STEP 18: BASIC CHECKS
*---------------------------------------------------------

tab pct_low_birth_weight

summarize pct_low_birth_weight

describe

*=========================================================
* END OF SCRIPT
*=========================================================
```
