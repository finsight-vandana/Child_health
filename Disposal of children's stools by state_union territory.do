clear all
set more off

use "C:\Users\goyal\Downloads\NFHS5_ChildHealth\Raw_Data\IAKR7EFL.DTA", clear

gen wt = v005/1000000

capture confirm variable b19
if _rc {
gen b19 = v008 - b3
}

keep if b5==1
keep if b19 < 24
keep if b9==0

sort caseid bidx
by caseid: keep if _n==1

decode sdist, gen(district_name)
decode v024, gen(state_name)

gen district_code = sdist

gen stool_child_toilet = h34==0
gen stool_to_toilet = h34==1
gen stool_to_drain = h34==2
gen stool_garbage = h34==3
gen stool_buried = h34==4
gen stool_open = h34==5
gen stool_other = h34==6
gen stool_dk = h34==8

gen stool_safe = stool_child_toilet==1 | stool_to_toilet==1 | stool_buried==1

gen age_0_5 = b19 < 6
gen age_6_11 = b19>=6 & b19<=11
gen age_12_17 = b19>=12 & b19<=17
gen age_18_23 = b19>=18 & b19<=23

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

gen mother_smokes = 0

foreach x in v463a v463b v463c v463d v463e v463f v463g v463h v463i v463j v463k v463l v463m v463n v463o v463p v463q v463r v463s v463t v463u v463v v463w v463x v463y v463z {
capture confirm variable `x'
if !_rc {
replace mother_smokes = 1 if `x'==1
}
}

gen mother_not_smoke = mother_smokes==0

gen wealth_lowest = v190==1
gen wealth_second = v190==2
gen wealth_middle = v190==3
gen wealth_fourth = v190==4
gen wealth_highest = v190==5

tab v116, gen(toilet_)

rename toilet_1 toilet_flush_piped_sewer
rename toilet_2 toilet_flush_septic
rename toilet_3 toilet_flush_pit
rename toilet_4 toilet_flush_elsewhere
rename toilet_5 toilet_flush_dk
rename toilet_6 toilet_vip_latrine
rename toilet_7 toilet_pit_slab
rename toilet_8 toilet_open_pit
rename toilet_9 toilet_no_facility
rename toilet_10 toilet_composting
rename toilet_11 toilet_dry
rename toilet_12 toilet_other
capture rename toilet_13 toilet_not_dejure

label variable caseid "Unique case identification number for interviewed mother and child"
label variable v001 "Cluster number"
label variable v002 "Household number"
label variable v003 "Mother/respondent line number"
label variable v021 "Primary sampling unit"
label variable v022 "Sample strata"
label variable v005 "Women's individual sample weight"
label variable wt "DHS normalized weight: v005 divided by 1000000"
label variable bidx "Birth index of child"
label variable b19 "Child age in completed months"
label variable district_code "District code from sdist"
label variable district_name "District name decoded from sdist"
label variable state_name "State/union territory name decoded from v024"

label variable stool_child_toilet "Child stool disposal: child used toilet or latrine"
label variable stool_to_toilet "Child stool disposal: stool put/rinsed into toilet or latrine"
label variable stool_to_drain "Child stool disposal: stool put/rinsed into drain or ditch"
label variable stool_garbage "Child stool disposal: stool thrown in garbage"
label variable stool_buried "Child stool disposal: stool buried"
label variable stool_open "Child stool disposal: stool left in the open"
label variable stool_other "Child stool disposal: other method"
label variable stool_dk "Child stool disposal: don't know"
label variable stool_safe "Appropriate stool disposal: used toilet/latrine, put/rinsed into toilet, or buried"

label variable age_0_5 "Child age: less than 6 months"
label variable age_6_11 "Child age: 6 to 11 months"
label variable age_12_17 "Child age: 12 to 17 months"
label variable age_18_23 "Child age: 18 to 23 months"

label variable sex_male "Sex of child: male"
label variable sex_female "Sex of child: female"
label variable residence_urban "Place of residence: urban"
label variable residence_rural "Place of residence: rural"

label variable religion_hindu "Religion: Hindu"
label variable religion_muslim "Religion: Muslim"
label variable religion_christian "Religion: Christian"
label variable religion_sikh "Religion: Sikh"
label variable religion_buddhist "Religion: Buddhist or Neo-Buddhist"
label variable religion_jain "Religion: Jain"
capture label variable religion_jewish "Religion: Jewish"
capture label variable religion_parsi "Religion: Parsi/Zoroastrian"
capture label variable religion_no_religion "Religion: no religion"
capture label variable religion_other "Religion: other"

label variable mother_schooling_none "Mother's schooling: no schooling"
label variable mother_schooling_lt5 "Mother's schooling: less than 5 years complete"
label variable mother_schooling_5_7 "Mother's schooling: 5 to 7 years complete"
label variable mother_schooling_8_9 "Mother's schooling: 8 to 9 years complete"
label variable mother_schooling_10_11 "Mother's schooling: 10 to 11 years complete"
label variable mother_schooling_12plus "Mother's schooling: 12 or more years complete"

label variable caste_sc "Caste/tribe using s116: Scheduled caste"
label variable caste_st "Caste/tribe using s116: Scheduled tribe"
label variable caste_obc "Caste/tribe using s116: Other backward class"
label variable caste_none "Caste/tribe using s116: none of them"
capture label variable caste_dontknow "Caste/tribe using s116: don't know"

label variable mother_smokes "Mother currently smokes cigarettes/tobacco"
label variable mother_not_smoke "Mother does not currently smoke cigarettes/tobacco"

label variable wealth_lowest "Household wealth quintile: lowest"
label variable wealth_second "Household wealth quintile: second"
label variable wealth_middle "Household wealth quintile: middle"
label variable wealth_fourth "Household wealth quintile: fourth"
label variable wealth_highest "Household wealth quintile: highest"

label variable toilet_flush_piped_sewer "Toilet facility: flush to piped sewer system"
label variable toilet_flush_septic "Toilet facility: flush to septic tank"
label variable toilet_flush_pit "Toilet facility: flush to pit latrine"
label variable toilet_flush_elsewhere "Toilet facility: flush to somewhere else"
label variable toilet_flush_dk "Toilet facility: flush, destination not known"
label variable toilet_vip_latrine "Toilet facility: ventilated improved pit latrine"
label variable toilet_pit_slab "Toilet facility: pit latrine with slab"
label variable toilet_open_pit "Toilet facility: pit latrine without slab or open pit"
label variable toilet_no_facility "Toilet facility: no facility, bush, or field"
label variable toilet_composting "Toilet facility: composting toilet"
label variable toilet_dry "Toilet facility: dry toilet"
label variable toilet_other "Toilet facility: other toilet facility"
capture label variable toilet_not_dejure "Toilet facility: child not a de jure resident"

keep caseid v001 v002 v003 v021 v022 v005 wt bidx b19 district_code district_name state_name stool_child_toilet stool_to_toilet stool_to_drain stool_garbage stool_buried stool_open stool_other stool_dk stool_safe age_0_5 age_6_11 age_12_17 age_18_23 sex_male sex_female residence_urban residence_rural religion_* mother_schooling_* caste_* mother_smokes mother_not_smoke wealth_lowest wealth_second wealth_middle wealth_fourth wealth_highest toilet_*

export delimited using "C:\Users\goyal\Downloads\NFHS5_ChildHealth\Table_9_17_Stool_Disposal_Raw_Microdata_0_1.csv", replace

export excel using "C:\Users\goyal\Downloads\NFHS5_ChildHealth\Table_9_17_Stool_Disposal_Raw_Microdata_0_1.xlsx", firstrow(varlabels) replace

save "C:\Users\goyal\Downloads\NFHS5_ChildHealth\Table_9_17_Stool_Disposal_Raw_Microdata_0_1.dta", replace