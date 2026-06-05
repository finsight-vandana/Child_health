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

gen dia_treat = 0

foreach x in h12a h12b h12c h12d h12e h12f h12g h12h h12i h12j h12k h12l h12na h12nb h12nc h12nd h12ne h12m h12n h12o h12p h12q h12r h12s h12t h12u h12v h12w h12x {
capture confirm variable `x'
if !_rc {
replace dia_treat = 1 if `x'==1
}
}

gen ors_packet = 0
replace ors_packet = 1 if h13==1 | h13==2 | h13b==1

gen gruel = 0
replace gruel = 1 if h14==1 | h14==2

gen ors_or_gruel = 0
replace ors_or_gruel = 1 if ors_packet==1 | gruel==1

gen inc_fluids = 0
replace inc_fluids = 1 if h38==5

gen ort = 0
replace ort = 1 if ors_packet==1 | gruel==1 | inc_fluids==1

gen zinc = 0
replace zinc = 1 if h15e==1

gen ors_zinc = 0
replace ors_zinc = 1 if ors_packet==1 & zinc==1

gen ors_incfluids = 0
replace ors_incfluids = 1 if ors_packet==1 | inc_fluids==1

gen cont_feeding = 0
replace cont_feeding = 1 if h39==3 | h39==4 | h39==5

gen contfeed_ort = 0
replace contfeed_ort = 1 if cont_feeding==1 & ort==1

gen antibiotic = 0
replace antibiotic = 1 if h15==1 | h15b==1

gen antimotility = 0
replace antimotility = 1 if h15a==1

gen other_drug = 0
foreach x in h15f h15g h15h h15i h15j h15k h15l h15m {
capture confirm variable `x'
if !_rc {
replace other_drug = 1 if `x'==1
}
}

gen iv_solution = 0
replace iv_solution = 1 if h15c==1

gen home_remedy = 0
replace home_remedy = 1 if h15d==1
capture confirm variable h20
if !_rc {
replace home_remedy = 1 if h20==1
}

gen no_treatment = 0
replace no_treatment = 1 if h21a==1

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

gen mschool_none = v133==0
gen mschool_lt5 = v133>=1 & v133<=4
gen mschool_5_7 = v133>=5 & v133<=7
gen mschool_8_9 = v133>=8 & v133<=9
gen mschool_10_11 = v133>=10 & v133<=11
gen mschool_12plus = v133>=12

tab s116, gen(caste_)
rename caste_1 caste_sc
rename caste_2 caste_st
rename caste_3 caste_obc
rename caste_4 caste_none
rename caste_5 caste_dontknow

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

tab v024, gen(state_)

tab v113, gen(water_)
tab v116, gen(toilet_)

label variable diarrhoea "Child had diarrhoea in last 2 weeks"
label variable dia_treat "Advice or treatment sought from health facility or provider"
label variable ors_packet "Given fluid from ORS packet or pre-packaged ORS fluid"
label variable gruel "Given gruel or recommended homemade fluid"
label variable ors_or_gruel "Given either ORS or gruel"
label variable inc_fluids "Given increased fluids"
label variable ort "Given ORT: ORS, gruel, or increased fluids"
label variable zinc "Given zinc"
label variable ors_zinc "Given ORS and zinc"
label variable ors_incfluids "Given ORS or increased fluids"
label variable cont_feeding "Continued feeding"
label variable contfeed_ort "Continued feeding and ORT"
label variable antibiotic "Given antibiotic drug"
label variable antimotility "Given anti-motility drug"
label variable other_drug "Given other drug"
label variable iv_solution "Given intravenous solution"
label variable home_remedy "Given home remedy, herbal, or other"
label variable no_treatment "Given no treatment"
label variable district_name "District name from sdist"
label variable state_name "State/union territory name"
label variable mschool_none "Mother schooling: no schooling"
label variable mschool_lt5 "Mother schooling: less than 5 years complete"
label variable mschool_5_7 "Mother schooling: 5-7 years complete"
label variable mschool_8_9 "Mother schooling: 8-9 years complete"
label variable mschool_10_11 "Mother schooling: 10-11 years complete"
label variable mschool_12plus "Mother schooling: 12 or more years complete"

keep caseid v001 v002 v003 v021 v022 v005 wt bidx b19 district_code district_name state_name diarrhoea dia_treat ors_packet gruel ors_or_gruel inc_fluids ort zinc ors_zinc ors_incfluids cont_feeding contfeed_ort antibiotic antimotility other_drug iv_solution home_remedy no_treatment age_0_5 age_6_11 age_12_23 age_24_35 age_36_47 age_48_59 sex_male sex_female residence_urban residence_rural religion_* mschool_none mschool_lt5 mschool_5_7 mschool_8_9 mschool_10_11 mschool_12plus caste_* mother_smokes mother_not_smoke wealth_lowest wealth_second wealth_middle wealth_fourth wealth_highest state_* water_* toilet_*

export delimited using "C:\Users\goyal\Downloads\NFHS5_ChildHealth\Table_9_12_Diarrhoea_Raw_Microdata_0_1.csv", replace

save "C:\Users\goyal\Downloads\NFHS5_ChildHealth\Table_9_12_Diarrhoea_Raw_Microdata_0_1.dta", replace
label variable caseid "Unique case identification number for interviewed woman and child"

label variable v001 "Cluster number / primary sampling unit"

label variable v002 "Household number within cluster"

label variable v003 "Respondent line number within household"

label variable v021 "Primary sampling unit used for survey design"

label variable v022 "Sample strata used for survey design and variance estimation"

label variable v005 "Women's individual sample weight with 6 implied decimal places"

label variable wt "Normalized DHS sampling weight calculated as v005 divided by 1000000"

label variable bidx "Birth index number of child ordered from most recent birth"

label variable b19 "Age of child in completed months"

label variable district_code "District code from NFHS district variable sdist"

label variable district_name "District name decoded from NFHS district variable sdist"

label variable state_name "State or union territory name decoded from NFHS state variable v024"

label variable diarrhoea "Child under age 5 had diarrhoea during the 2 weeks preceding the survey"

label variable dia_treat "Advice or treatment was sought from a public health facility, private health facility, provider, or shop for diarrhoea episode"

label variable ors_packet "Child was given fluid made from ORS packet or pre-packaged ORS liquid during diarrhoea episode"

label variable gruel "Child was given gruel or recommended homemade fluid during diarrhoea episode"

label variable ors_or_gruel "Child received either ORS fluid or gruel/recommended homemade fluid during diarrhoea episode"

label variable inc_fluids "Child was given increased fluids during diarrhoea episode"

label variable ort "Child received oral rehydration therapy defined as ORS fluid, gruel/recommended homemade fluid, or increased fluids"

label variable zinc "Child was given zinc tablets or zinc syrup during diarrhoea episode"

label variable ors_zinc "Child received both ORS and zinc treatment during diarrhoea episode"

label variable ors_incfluids "Child received ORS fluid or increased fluids during diarrhoea episode"

label variable cont_feeding "Child continued feeding during diarrhoea episode including more food, same food, or somewhat less food than usual"

label variable contfeed_ort "Child received both continued feeding and oral rehydration therapy during diarrhoea episode"

label variable antibiotic "Child was given antibiotic medicine during diarrhoea episode"

label variable antimotility "Child was given anti-motility medicine during diarrhoea episode"

label variable other_drug "Child was given another medicine not classified as antibiotic, anti-motility medicine, zinc, or ORS"

label variable iv_solution "Child was given intravenous solution during diarrhoea episode"

label variable home_remedy "Child was given home remedy, herbal medicine, or other traditional treatment during diarrhoea episode"

label variable no_treatment "Child did not receive any treatment, advice, medicine, ORS, ORT, or home remedy during diarrhoea episode"

label variable age_0_5 "Child age category: less than 6 completed months"

label variable age_6_11 "Child age category: 6 to 11 completed months"

label variable age_12_23 "Child age category: 12 to 23 completed months"

label variable age_24_35 "Child age category: 24 to 35 completed months"

label variable age_36_47 "Child age category: 36 to 47 completed months"

label variable age_48_59 "Child age category: 48 to 59 completed months"

label variable sex_male "Sex of child: male"

label variable sex_female "Sex of child: female"

label variable residence_urban "Place of residence: urban area"

label variable residence_rural "Place of residence: rural area"

label variable religion_hindu "Religion of household/respondent: Hindu"

label variable religion_muslim "Religion of household/respondent: Muslim"

label variable religion_christian "Religion of household/respondent: Christian"

label variable religion_sikh "Religion of household/respondent: Sikh"

label variable religion_buddhist "Religion of household/respondent: Buddhist or Neo-Buddhist"

label variable religion_jain "Religion of household/respondent: Jain"

capture label variable religion_jewish "Religion of household/respondent: Jewish"

capture label variable religion_parsi "Religion of household/respondent: Parsi or Zoroastrian"

capture label variable religion_no_religion "Religion of household/respondent: No religion"

capture label variable religion_other "Religion of household/respondent: Other religion"

label variable mother_schooling_none "Mother's education level: no schooling completed"

label variable mother_schooling_lt5 "Mother's education level: less than 5 years of schooling completed"

label variable mother_schooling_5_7 "Mother's education level: 5 to 7 years of schooling completed"

label variable mother_schooling_8_9 "Mother's education level: 8 to 9 years of schooling completed"

label variable mother_schooling_10_11 "Mother's education level: 10 to 11 years of schooling completed"

label variable mother_schooling_12plus "Mother's education level: 12 or more years of schooling completed"

label variable caste_sc "Caste or tribe category using s116: Scheduled caste"

label variable caste_st "Caste or tribe category using s116: Scheduled tribe"

label variable caste_obc "Caste or tribe category using s116: Other backward class"

label variable caste_none "Caste or tribe category using s116: None of the listed caste or tribe categories"

capture label variable caste_dontknow "Caste or tribe category using s116: Don't know"

label variable mother_smokes "Mother currently smokes cigarettes, bidis, tobacco, or any smoking product"

label variable mother_not_smoke "Mother does not currently smoke cigarettes, bidis, tobacco, or any smoking product"

label variable wealth_lowest "Household wealth quintile category: lowest"

label variable wealth_second "Household wealth quintile category: second"

label variable wealth_middle "Household wealth quintile category: middle"

label variable wealth_fourth "Household wealth quintile category: fourth"

label variable wealth_highest "Household wealth quintile category: highest"

label variable water_piped_dwelling "Main source of drinking water: piped water into dwelling"

label variable water_piped_yard "Main source of drinking water: piped water into yard or plot"

label variable water_public_tap "Main source of drinking water: public tap or standpipe"

label variable water_tubewell "Main source of drinking water: tube well or borehole"

label variable water_protected_well "Main source of drinking water: protected dug well"

label variable water_unprotected_well "Main source of drinking water: unprotected dug well"

label variable water_protected_spring "Main source of drinking water: protected spring"

label variable water_unprotected_spring "Main source of drinking water: unprotected spring"

label variable water_rainwater "Main source of drinking water: rainwater"

label variable water_tanker "Main source of drinking water: tanker truck or cart with small tank"

label variable water_surface "Main source of drinking water: surface water including river, dam, lake, pond, stream, canal, or irrigation channel"

capture label variable water_bottled "Main source of drinking water: bottled water"

capture label variable water_other "Main source of drinking water: other source"

label variable toilet_flush_piped_sewer "Type of toilet facility: flush toilet connected to piped sewer system"

label variable toilet_flush_septic "Type of toilet facility: flush toilet connected to septic tank"

label variable toilet_flush_pit "Type of toilet facility: flush toilet connected to pit latrine"

label variable toilet_flush_elsewhere "Type of toilet facility: flush toilet connected somewhere else"

label variable toilet_flush_dk "Type of toilet facility: flush toilet but destination unknown"

label variable toilet_vip_latrine "Type of toilet facility: ventilated improved pit latrine"

label variable toilet_pit_slab "Type of toilet facility: pit latrine with slab"

label variable toilet_open_pit "Type of toilet facility: pit latrine without slab or open pit"

label variable toilet_composting "Type of toilet facility: composting toilet"

label variable toilet_bucket "Type of toilet facility: bucket toilet"

label variable toilet_hanging "Type of toilet facility: hanging toilet or hanging latrine"

label variable toilet_no_facility "Type of toilet facility: no facility, bush, or open field"

capture label variable toilet_other "Type of toilet facility: other toilet facility"
