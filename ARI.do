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

decode sdist, gen(district_name)
decode v024, gen(state_name)

gen district_code = sdist

gen ari_symptom = 0
replace ari_symptom = 1 if h31b==1 & (h31c==1 | h31c==3)

gen ari_treatment = .
replace ari_treatment = 0 if ari_symptom==1

foreach x in h32a h32b h32c h32d h32e h32f h32g h32h h32i h32j h32k h32l h32m h32n h32o h32p h32q h32r h32s h32u h32v h32w h32x {
capture confirm variable `x'
if !_rc {
replace ari_treatment = 1 if ari_symptom==1 & `x'==1
}
}

gen ari_same_next_day = .
replace ari_same_next_day = 0 if ari_symptom==1
replace ari_same_next_day = 1 if ari_symptom==1 & ari_treatment==1 & (h46b==0 | h46b==1)

gen age_0_5 = b19 < 6
gen age_6_11 = b19>=6 & b19<=11
gen age_12_23 = b19>=12 & b19<=23
gen age_24_35 = b19>=24 & b19<=35
gen age_36_47 = b19>=36 & b19<=47
gen age_48_59 = b19>=48 & b19<=59

gen sex_male = b4==1
gen sex_female = b4==2

gen residence_urban = v025==1
gen residence_rural = v025==2

tab v130, gen(religion_)

gen mschool_none = v133==0
gen mschool_lt5 = v133>=1 & v133<=4
gen mschool_5_7 = v133>=5 & v133<=7
gen mschool_8_9 = v133>=8 & v133<=9
gen mschool_10_11 = v133>=10 & v133<=11
gen mschool_12plus = v133>=12

tab s116, gen(caste_tribe_)

gen mother_smokes = 0

foreach x in v463a v463b v463c v463d v463e v463f v463g v463h v463i v463j v463k v463l v463m v463n v463o v463p v463q v463r v463s v463t v463u v463v v463w v463x v463y v463z {
capture confirm variable `x'
if !_rc {
replace mother_smokes = 1 if `x'==1
}
}

gen mother_not_smoke = mother_smokes==0

gen fuel_elec_gas = v161==1 | v161==2 | v161==3
gen fuel_kerosene = v161==4
gen fuel_coal = v161==5
gen fuel_charcoal = v161==6
gen fuel_wood_straw = v161==7 | v161==8 | v161==9
gen fuel_dung = v161==10
gen fuel_other = v161==11 | v161==95 | v161==96

gen wealth_lowest = v190==1
gen wealth_second = v190==2
gen wealth_middle = v190==3
gen wealth_fourth = v190==4
gen wealth_highest = v190==5

tab v024, gen(state_)

label variable caseid "Case identification"
label variable v001 "Cluster number"
label variable v002 "Household number"
label variable v003 "Mother/respondent line number"
label variable v021 "Primary sampling unit"
label variable v022 "Sample strata"
label variable v005 "Women's individual sample weight"
label variable wt "DHS weight divided by 1000000"
label variable bidx "Birth index"
label variable b19 "Child age in months"
label variable district_code "District code from sdist"
label variable district_name "District name from sdist"
label variable state_name "State/union territory name"
label variable ari_symptom "ARI symptom: cough with chest-related short/rapid or difficult breathing"
label variable ari_treatment "ARI treatment sought from health facility/provider"
label variable ari_same_next_day "ARI treatment sought same day or next day"
label variable age_0_5 "Age <6 months"
label variable age_6_11 "Age 6-11 months"
label variable age_12_23 "Age 12-23 months"
label variable age_24_35 "Age 24-35 months"
label variable age_36_47 "Age 36-47 months"
label variable age_48_59 "Age 48-59 months"
label variable sex_male "Male child"
label variable sex_female "Female child"
label variable residence_urban "Urban residence"
label variable residence_rural "Rural residence"
label variable mschool_none "Mother schooling: no schooling"
label variable mschool_lt5 "Mother schooling: less than 5 years complete"
label variable mschool_5_7 "Mother schooling: 5-7 years complete"
label variable mschool_8_9 "Mother schooling: 8-9 years complete"
label variable mschool_10_11 "Mother schooling: 10-11 years complete"
label variable mschool_12plus "Mother schooling: 12 or more years complete"
label variable mother_smokes "Mother smokes cigarettes/tobacco"
label variable mother_not_smoke "Mother does not smoke cigarettes/tobacco"
label variable fuel_elec_gas "Cooking fuel: electricity or gas"
label variable fuel_kerosene "Cooking fuel: kerosene"
label variable fuel_coal "Cooking fuel: coal/lignite"
label variable fuel_charcoal "Cooking fuel: charcoal"
label variable fuel_wood_straw "Cooking fuel: wood/straw"
label variable fuel_dung "Cooking fuel: animal dung"
label variable fuel_other "Cooking fuel: other"
label variable wealth_lowest "Wealth quintile: lowest"
label variable wealth_second "Wealth quintile: second"
label variable wealth_middle "Wealth quintile: middle"
label variable wealth_fourth "Wealth quintile: fourth"
label variable wealth_highest "Wealth quintile: highest"
label variable mschool_none "Mother schooling: no schooling"

label variable mschool_lt5 "Mother schooling: less than 5 years complete"

label variable mschool_5_7 "Mother schooling: 5-7 years complete"

label variable mschool_8_9 "Mother schooling: 8-9 years complete"

label variable mschool_10_11 "Mother schooling: 10-11 years complete"

label variable mschool_12plus "Mother schooling: 12 or more years complete"

keep caseid v001 v002 v003 v021 v022 v005 bidx wt b19 district_code district_name state_name ari_symptom ari_treatment ari_same_next_day age_0_5 age_6_11 age_12_23 age_24_35 age_36_47 age_48_59 sex_male sex_female residence_urban residence_rural religion_* mschool_none mschool_lt5 mschool_5_7 mschool_8_9 mschool_10_11 mschool_12plus caste_tribe_* mother_smokes mother_not_smoke fuel_elec_gas fuel_kerosene fuel_coal fuel_charcoal fuel_wood_straw fuel_dung fuel_other wealth_lowest wealth_second wealth_middle wealth_fourth wealth_highest state_*


rename religion_1 religion_hindu
rename religion_2 religion_muslim
rename religion_3 religion_christian
rename religion_4 religion_sikh
rename religion_5 religion_buddhist
rename religion_6 religion_jain
rename religion_7 religion_jewish
rename religion_8 religion_parsi
rename religion_9 religion_no_religion
rename religion_10 religion_other
rename caste_tribe_1 caste_sc
rename caste_tribe_2 caste_st
rename caste_tribe_3 caste_obc
rename caste_tribe_4 caste_none
rename caste_tribe_5 caste_dk
