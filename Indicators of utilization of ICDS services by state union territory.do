clear all
set more off

use "C:\Users\goyal\Downloads\NFHS5_ChildHealth\Raw_Data\IAKR7EFL.DTA", clear

gen wt = v005/1000000

capture confirm variable b19
if _rc {
gen b19 = v008 - b3
}

keep if b5==1
keep if b19 < 72

decode sdist, gen(district_name)
decode v024, gen(state_name)

gen district_code = sdist

gen child_age_0_71 = b19>=0 & b19<=71
gen child_age_0_59 = b19>=0 & b19<=59
gen child_age_36_71 = b19>=36 & b19<=71

gen awc_any_service = s558==1
gen awc_food_supplement = inlist(s559,1,2,3)
gen awc_health_checkup = inlist(s560,1,2,3)
gen awc_immunization = s561==1
gen awc_preschool = inlist(s562,1,2,3) & child_age_36_71==1
gen awc_weighed = inlist(s563,1,2,3) & child_age_0_59==1
gen awc_counselling_after_weigh = s564==1 & awc_weighed==1

gen sex_male = b4==1
gen sex_female = b4==2

gen residence_urban = v025==1
gen residence_rural = v025==2

tab v130, gen(religion_)
rename religion_1 religion_hindu
rename religion_2 religion_muslim
rename religion_3 religion_christian
rename religion_4 religion_sikh
rename religion_5 religion_buddhist
rename religion_6 religion_jain
capture rename religion_7 religion_jewish
capture rename religion_8 religion_parsi
capture rename religion_9 religion_no_religion
capture rename religion_10 religion_other

gen mother_schooling_none = v133==0
gen mother_schooling_lt5 = v133>=1 & v133<=4
gen mother_schooling_5_7 = v133>=5 & v133<=7
gen mother_schooling_8_9 = v133>=8 & v133<=9
gen mother_schooling_10_11 = v133>=10 & v133<=11
gen mother_schooling_12plus = v133>=12

tab s116, gen(caste_)
rename caste_1 caste_sc
rename caste_2 caste_st
rename caste_3 caste_obc
rename caste_4 caste_none
capture rename caste_5 caste_dontknow

gen wealth_lowest = v190==1
gen wealth_second = v190==2
gen wealth_middle = v190==3
gen wealth_fourth = v190==4
gen wealth_highest = v190==5

label variable caseid "Unique mother-child case identification"
label variable v001 "Cluster number"
label variable v002 "Household number"
label variable v003 "Mother/respondent line number"
label variable v021 "Primary sampling unit"
label variable v022 "Sample strata"
label variable v005 "Woman individual sample weight"
label variable wt "DHS normalized weight: v005 divided by 1000000"
label variable bidx "Birth index of child"
label variable b19 "Child age in completed months"
label variable district_code "District code from sdist"
label variable district_name "District name decoded from sdist"
label variable state_name "State/union territory name decoded from v024"

label variable child_age_0_71 "Eligibility flag: living child age 0-71 months"
label variable child_age_0_59 "Eligibility flag: living child age 0-59 months"
label variable child_age_36_71 "Eligibility flag: living child age 36-71 months"

label variable awc_any_service "ICDS/AWC: child age 0-71 months received any service from anganwadi centre in last 12 months"
label variable awc_food_supplement "ICDS/AWC: child received supplementary food from anganwadi centre in last 12 months"
label variable awc_health_checkup "ICDS/AWC: child received health check-up from anganwadi centre in last 12 months"
label variable awc_immunization "ICDS/AWC: child received immunization through anganwadi centre in last 12 months"
label variable awc_preschool "ICDS/AWC: child age 36-71 months went to anganwadi centre for early childhood care or preschool"
label variable awc_weighed "ICDS/AWC: child age 0-59 months was weighed by anganwadi centre in last 12 months"
label variable awc_counselling_after_weigh "ICDS/AWC: mother received counselling from anganwadi centre after child was weighed"

label variable sex_male "Sex of child: male"
label variable sex_female "Sex of child: female"
label variable residence_urban "Place of residence: urban"
label variable residence_rural "Place of residence: rural"

label variable religion_hindu "Religion: Hindu"
label variable religion_muslim "Religion: Muslim"
label variable religion_christian "Religion: Christian"
label variable religion_sikh "Religion: Sikh"
label variable religion_buddhist "Religion: Buddhist/Neo-Buddhist"
label variable religion_jain "Religion: Jain"
capture label variable religion_jewish "Religion: Jewish"
capture label variable religion_parsi "Religion: Parsi/Zoroastrian"
capture label variable religion_no_religion "Religion: no religion"
capture label variable religion_other "Religion: other religion"

label variable mother_schooling_none "Mother schooling: no schooling"
label variable mother_schooling_lt5 "Mother schooling: less than 5 years complete"
label variable mother_schooling_5_7 "Mother schooling: 5 to 7 years complete"
label variable mother_schooling_8_9 "Mother schooling: 8 to 9 years complete"
label variable mother_schooling_10_11 "Mother schooling: 10 to 11 years complete"
label variable mother_schooling_12plus "Mother schooling: 12 or more years complete"

label variable caste_sc "Caste/tribe using s116: Scheduled caste"
label variable caste_st "Caste/tribe using s116: Scheduled tribe"
label variable caste_obc "Caste/tribe using s116: Other backward class"
label variable caste_none "Caste/tribe using s116: none of them"
capture label variable caste_dontknow "Caste/tribe using s116: don't know"

label variable wealth_lowest "Household wealth quintile: lowest"
label variable wealth_second "Household wealth quintile: second"
label variable wealth_middle "Household wealth quintile: middle"
label variable wealth_fourth "Household wealth quintile: fourth"
label variable wealth_highest "Household wealth quintile: highest"

keep caseid v001 v002 v003 v021 v022 v005 wt bidx b19 district_code district_name state_name child_age_0_71 child_age_0_59 child_age_36_71 awc_any_service awc_food_supplement awc_health_checkup awc_immunization awc_preschool awc_weighed awc_counselling_after_weigh sex_male sex_female residence_urban residence_rural religion_* mother_schooling_* caste_* wealth_lowest wealth_second wealth_middle wealth_fourth wealth_highest

export delimited using "C:\Users\goyal\Downloads\NFHS5_ChildHealth\Table_9_18_ICDS_AWC_Raw_Microdata_0_1.csv", replace

export excel using "C:\Users\goyal\Downloads\NFHS5_ChildHealth\Table_9_18_ICDS_AWC_Raw_Microdata_0_1.xlsx", firstrow(varlabels) replace

save "C:\Users\goyal\Downloads\NFHS5_ChildHealth\Table_9_18_ICDS_AWC_Raw_Microdata_0_1.dta", replace
