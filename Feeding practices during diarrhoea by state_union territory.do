clear all
set more off

use "C:\Users\goyal\Downloads\NFHS5_ChildHealth\Raw_Data\IAKR7EFL.DTA", clear

gen wt = v005/1000000

capture confirm variable b19
if _rc {
gen b19 = v008 - b3
}

keep if b5==1
keep if b19 < 60

gen diarrhoea = 0
replace diarrhoea = 1 if h11==1 | h11==2

keep if diarrhoea==1

decode sdist, gen(district_name)
decode v024, gen(state_name)

gen district_code = sdist

****************************************************
* LIQUIDS GIVEN DURING DIARRHOEA
****************************************************

gen liquids_more = h38==5
gen liquids_same = h38==4
gen liquids_somewhat_less = h38==3
gen liquids_much_less = h38==2
gen liquids_none = h38==1
gen liquids_dk = h38==8

****************************************************
* FOOD GIVEN DURING DIARRHOEA
****************************************************

gen food_more = h39==5
gen food_same = h39==4
gen food_somewhat_less = h39==3
gen food_much_less = h39==2
gen food_none = h39==1
gen food_never_food = h39==7
gen food_dk = h39==8

****************************************************
* AGE GROUPS
****************************************************

gen age_0_5 = b19 < 6
gen age_6_11 = b19>=6 & b19<=11
gen age_12_23 = b19>=12 & b19<=23
gen age_24_35 = b19>=24 & b19<=35
gen age_36_47 = b19>=36 & b19<=47
gen age_48_59 = b19>=48 & b19<=59

****************************************************
* SEX
****************************************************

gen sex_male = b4==1
gen sex_female = b4==2

****************************************************
* RESIDENCE
****************************************************

gen residence_urban = v025==1
gen residence_rural = v025==2

****************************************************
* RELIGION
****************************************************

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

****************************************************
* MOTHER SCHOOLING
****************************************************

gen mother_schooling_none = v133==0
gen mother_schooling_lt5 = v133>=1 & v133<=4
gen mother_schooling_5_7 = v133>=5 & v133<=7
gen mother_schooling_8_9 = v133>=8 & v133<=9
gen mother_schooling_10_11 = v133>=10 & v133<=11
gen mother_schooling_12plus = v133>=12

****************************************************
* CASTE USING S116
****************************************************

tab s116, gen(caste_)

rename caste_1 caste_sc
rename caste_2 caste_st
rename caste_3 caste_obc
rename caste_4 caste_none

capture rename caste_5 caste_dontknow

****************************************************
* MOTHER SMOKING STATUS
****************************************************

gen mother_smokes = 0

foreach x in v463a v463b v463c v463d v463e v463f v463g v463h v463i v463j v463k v463l v463m v463n v463o v463p v463q v463r v463s v463t v463u v463v v463w v463x v463y v463z {
capture confirm variable `x'
if !_rc {
replace mother_smokes = 1 if `x'==1
}
}

gen mother_not_smoke = mother_smokes==0

****************************************************
* WEALTH QUINTILE
****************************************************

gen wealth_lowest = v190==1
gen wealth_second = v190==2
gen wealth_middle = v190==3
gen wealth_fourth = v190==4
gen wealth_highest = v190==5

****************************************************
* STATE DUMMIES
****************************************************

tab v024, gen(state_)

****************************************************
* LABEL VARIABLES
****************************************************

label variable diarrhoea "Child under age 5 had diarrhoea in the 2 weeks preceding the survey"

label variable liquids_more "Amount of liquids given during diarrhoea: more than usual"

label variable liquids_same "Amount of liquids given during diarrhoea: same as usual"

label variable liquids_somewhat_less "Amount of liquids given during diarrhoea: somewhat less than usual"

label variable liquids_much_less "Amount of liquids given during diarrhoea: much less than usual"

label variable liquids_none "Amount of liquids given during diarrhoea: none"

label variable liquids_dk "Amount of liquids given during diarrhoea: don't know"

label variable food_more "Amount of food given during diarrhoea: more than usual"

label variable food_same "Amount of food given during diarrhoea: same as usual"

label variable food_somewhat_less "Amount of food given during diarrhoea: somewhat less than usual"

label variable food_much_less "Amount of food given during diarrhoea: much less than usual"

label variable food_none "Amount of food given during diarrhoea: none"

label variable food_never_food "Child was never given supplementary food"

label variable food_dk "Amount of food given during diarrhoea: don't know"

label variable district_name "District name decoded from NFHS district variable sdist"

label variable state_name "State or union territory name decoded from NFHS state variable v024"

****************************************************
* KEEP FINAL VARIABLES
****************************************************

keep caseid v001 v002 v003 v021 v022 v005 wt bidx b19 district_code district_name state_name diarrhoea liquids_more liquids_same liquids_somewhat_less liquids_much_less liquids_none liquids_dk food_more food_same food_somewhat_less food_much_less food_none food_never_food food_dk age_0_5 age_6_11 age_12_23 age_24_35 age_36_47 age_48_59 sex_male sex_female residence_urban residence_rural religion_* mother_schooling_* caste_* mother_smokes mother_not_smoke wealth_lowest wealth_second wealth_middle wealth_fourth wealth_highest state_*

****************************************************
* EXPORT FILES
****************************************************

export delimited using "C:\Users\goyal\Downloads\NFHS5_ChildHealth\Table_9_13_Feeding_Practices_Diarrhoea_Raw_Microdata.csv", replace

save "C:\Users\goyal\Downloads\NFHS5_ChildHealth\Table_9_13_Feeding_Practices_Diarrhoea_Raw_Microdata.dta", replace
