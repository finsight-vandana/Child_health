****************************************************
* NFHS-5 CHILD VACCINATION UNIT-LEVEL MASTER DATASET
* One row = one child
* Table 9.3 / 9.4 / 9.5 indicators
****************************************************

clear all
set more off

cd "C:\Users\goyal\Downloads\NFHS5_ChildHealth"

use "Raw_Data\IAKR7EFL.DTA", clear

gen wt = v005/1000000

capture confirm variable b19
if _rc {
gen b19 = v008 - b3
}

keep if b5==1

gen age_group_12_23 = 0
replace age_group_12_23 = 1 if b19>=12 & b19<=23

gen age_group_24_35 = 0
replace age_group_24_35 = 1 if b19>=24 & b19<=35

keep if age_group_12_23==1 | age_group_24_35==1

gen mother_age_birth = int((b3 - v011)/12)

gen mother_age_birth_less20 = 0
replace mother_age_birth_less20 = 1 if mother_age_birth <20

gen mother_age_birth_20_29 = 0
replace mother_age_birth_20_29 = 1 if mother_age_birth>=20 & mother_age_birth<=29

gen mother_age_birth_30_39 = 0
replace mother_age_birth_30_39 = 1 if mother_age_birth>=30 & mother_age_birth<=39

gen mother_age_birth_40plus = 0
replace mother_age_birth_40plus = 1 if mother_age_birth>=40

gen birth_order_1 = 0
replace birth_order_1 = 1 if bord==1

gen birth_order_2_3 = 0
replace birth_order_2_3 = 1 if bord>=2 & bord<=3

gen birth_order_4plus = 0
replace birth_order_4plus = 1 if bord>=4

gen mother_smoking = 0
replace mother_smoking = 1 if v463a==1

****************************************************
* VACCINATION CARD SEEN
****************************************************

gen vacc_card_seen = 0
replace vacc_card_seen = 1 if inlist(h1,1,2)

****************************************************
* BCG
****************************************************

gen bcg_card = inlist(h2,1,2)
gen bcg_mother = h2==3
gen bcg_either = inlist(h2,1,2,3)

****************************************************
* POLIO
****************************************************

gen polio0_card = inlist(h0,1,2)
gen polio0_mother = h0==3
gen polio0_either = inlist(h0,1,2,3)

gen polio1_card = inlist(h4,1,2)
gen polio1_mother = h4==3
gen polio1_either = inlist(h4,1,2,3)

gen polio2_card = inlist(h6,1,2)
gen polio2_mother = h6==3
gen polio2_either = inlist(h6,1,2,3)

gen polio3_card = inlist(h8,1,2)
gen polio3_mother = h8==3
gen polio3_either = inlist(h8,1,2,3)

****************************************************
* DPT
****************************************************

gen dpt1_card = inlist(h3,1,2)
gen dpt1_mother = h3==3
gen dpt1_either = inlist(h3,1,2,3)

gen dpt2_card = inlist(h5,1,2)
gen dpt2_mother = h5==3
gen dpt2_either = inlist(h5,1,2,3)

gen dpt3_card = inlist(h7,1,2)
gen dpt3_mother = h7==3
gen dpt3_either = inlist(h7,1,2,3)

****************************************************
* HEPATITIS B
****************************************************

capture confirm variable h50
if !_rc {

gen hepb0_card = inlist(h50,1,2)
gen hepb0_mother = h50==3
gen hepb0_either = inlist(h50,1,2,3)

}

capture confirm variable h61
if !_rc {

gen hepb1_card = inlist(h61,1,2)
gen hepb1_mother = h61==3
gen hepb1_either = inlist(h61,1,2,3)

}

capture confirm variable h62
if !_rc {

gen hepb2_card = inlist(h62,1,2)
gen hepb2_mother = h62==3
gen hepb2_either = inlist(h62,1,2,3)

}

capture confirm variable h63
if !_rc {

gen hepb3_card = inlist(h63,1,2)
gen hepb3_mother = h63==3
gen hepb3_either = inlist(h63,1,2,3)

}
****************************************************
* PENTA
****************************************************

capture confirm variable h51
if !_rc {
gen penta1_card = inlist(h51,1,2)
gen penta1_mother = h51==3
gen penta1_either = inlist(h51,1,2,3)
}

capture confirm variable h52
if !_rc {
gen penta2_card = inlist(h52,1,2)
gen penta2_mother = h52==3
gen penta2_either = inlist(h52,1,2,3)
}

capture confirm variable h53
if !_rc {
gen penta3_card = inlist(h53,1,2)
gen penta3_mother = h53==3
gen penta3_either = inlist(h53,1,2,3)
}

****************************************************
* ROTAVIRUS
****************************************************

capture confirm variable h57
if !_rc {
gen rota1_card = inlist(h57,1,2)
gen rota1_mother = h57==3
gen rota1_either = inlist(h57,1,2,3)
}

capture confirm variable h58
if !_rc {
gen rota2_card = inlist(h58,1,2)
gen rota2_mother = h58==3
gen rota2_either = inlist(h58,1,2,3)
}

capture confirm variable h59
if !_rc {
gen rota3_card = inlist(h59,1,2)
gen rota3_mother = h59==3
gen rota3_either = inlist(h59,1,2,3)
}

****************************************************
* IPV
****************************************************

capture confirm variable h60
if !_rc {
gen ipv1_card = inlist(h60,1,2)
gen ipv1_mother = h60==3
gen ipv1_either = inlist(h60,1,2,3)
}

****************************************************
* JE
****************************************************

capture confirm variable h66
if !_rc {
gen je1_card = inlist(h66,1,2)
gen je1_mother = h66==3
gen je1_either = inlist(h66,1,2,3)
}

capture confirm variable h67
if !_rc {
gen je2_card = inlist(h67,1,2)
gen je2_mother = h67==3
gen je2_either = inlist(h67,1,2,3)
}

****************************************************
* MCV / MEASLES
****************************************************

gen mcv1_card = inlist(h9,1,2)
gen mcv1_mother = h9==3
gen mcv1_either = inlist(h9,1,2,3)

capture confirm variable h9a
if !_rc {
gen mcv2_card = inlist(h9a,1,2)
gen mcv2_mother = h9a==3
gen mcv2_either = inlist(h9a,1,2,3)
}

****************************************************
* PENTA OR DPT
****************************************************

gen penta_or_dpt1_either = 0
replace penta_or_dpt1_either = 1 if dpt1_either==1

capture confirm variable penta1_either
if !_rc {
replace penta_or_dpt1_either = 1 if penta1_either==1
}

gen penta_or_dpt2_either = 0
replace penta_or_dpt2_either = 1 if dpt2_either==1

capture confirm variable penta2_either
if !_rc {
replace penta_or_dpt2_either = 1 if penta2_either==1
}

gen penta_or_dpt3_either = 0
replace penta_or_dpt3_either = 1 if dpt3_either==1

capture confirm variable penta3_either
if !_rc {
replace penta_or_dpt3_either = 1 if penta3_either==1
}


****************************************************
* FULLY BASIC VACCINATED
****************************************************

gen fully_basic = 0
replace fully_basic = 1 if bcg_either==1 & mcv1_either==1 & penta_or_dpt1_either==1 & penta_or_dpt2_either==1 & penta_or_dpt3_either==1 & polio1_either==1 & polio2_either==1 & polio3_either==1

****************************************************
* NO VACCINATION
****************************************************

gen no_vaccination = 0
replace no_vaccination = 1 if bcg_either==0 & polio0_either==0 & polio1_either==0 & polio2_either==0 & polio3_either==0 & dpt1_either==0 & dpt2_either==0 & dpt3_either==0 & mcv1_either==0

****************************************************
* ALL AGE APPROPRIATE VACCINATION
* This is approximate unit-level 0/1 availability-based version
****************************************************

gen all_age_appropriate = 0
replace all_age_appropriate = 1 if age_group_12_23==1 & fully_basic==1

capture confirm variable mcv2_either
if !_rc {
capture confirm variable hepb0_either
if !_rc {
capture confirm variable hepb1_either
if !_rc {
capture confirm variable hepb2_either
if !_rc {
capture confirm variable hepb3_either
if !_rc {
capture confirm variable rota1_either
if !_rc {
capture confirm variable rota2_either
if !_rc {
capture confirm variable rota3_either
if !_rc {
capture confirm variable je1_either
if !_rc {
capture confirm variable je2_either
if !_rc {
replace all_age_appropriate = 1 if age_group_24_35==1 & bcg_either==1 & mcv1_either==1 & mcv2_either==1 & hepb0_either==1 & hepb1_either==1 & hepb2_either==1 & hepb3_either==1 & penta_or_dpt1_either==1 & penta_or_dpt2_either==1 & penta_or_dpt3_either==1 & polio1_either==1 & polio2_either==1 & polio3_either==1 & rota1_either==1 & rota2_either==1 & rota3_either==1 & je1_either==1 & je2_either==1
}
}
}
}
}
}
}
}
}
}

****************************************************
* KEEP FINAL UNIT-LEVEL VARIABLES
****************************************************

keep sdist caseid bidx v001 v002 v003 v021 v022 v024 v025 s116 v106 v130 v190 v463a b4 b5 b19 bord wt age_group_12_23 age_group_24_35 mother_age_birth mother_age_birth_less20 mother_age_birth_20_29 mother_age_birth_30_39 mother_age_birth_40plus birth_order_1 birth_order_2_3 birth_order_4plus mother_smoking vacc_card_seen bcg_card bcg_mother bcg_either polio0_card polio0_mother polio0_either polio1_card polio1_mother polio1_either polio2_card polio2_mother polio2_either polio3_card polio3_mother polio3_either dpt1_card dpt1_mother dpt1_either dpt2_card dpt2_mother dpt2_either dpt3_card dpt3_mother dpt3_either mcv1_card mcv1_mother mcv1_either fully_basic no_vaccination all_age_appropriate hepb0_either hepb1_card hepb1_mother hepb1_either hepb2_card hepb2_mother hepb2_either hepb3_card hepb3_mother hepb3_either 




capture confirm variable hepb0_card
if !_rc {
keep caseid bidx v001 v002 v003 v021 v022 v024 v025 s116 v106 v130 v190 v463a b4 b5 b19 bord wt age_group_12_23 age_group_24_35 mother_age_birth mother_age_birth_less20 mother_age_birth_20_29 mother_age_birth_30_39 mother_age_birth_40plus birth_order_1 birth_order_2_3 birth_order_4plus mother_smoking vacc_card_seen bcg_card bcg_mother bcg_either polio0_card polio0_mother polio0_either polio1_card polio1_mother polio1_either polio2_card polio2_mother polio2_either polio3_card polio3_mother polio3_either dpt1_card dpt1_mother dpt1_either dpt2_card dpt2_mother dpt2_either dpt3_card dpt3_mother dpt3_either hepb0_card hepb0_mother hepb0_either hepb1_card hepb1_mother hepb1_either hepb2_card hepb2_mother hepb2_either hepb3_card hepb3_mother hepb3_either penta1_card penta1_mother penta1_either penta2_card penta2_mother penta2_either penta3_card penta3_mother penta3_either rota1_card rota1_mother rota1_either rota2_card rota2_mother rota2_either rota3_card rota3_mother rota3_either ipv1_card ipv1_mother ipv1_either je1_card je1_mother je1_either je2_card je2_mother je2_either mcv1_card mcv1_mother mcv1_either mcv2_card mcv2_mother mcv2_either penta_or_dpt1_either penta_or_dpt2_either penta_or_dpt3_either fully_basic no_vaccination all_age_appropriate
}

****************************************************
* SAVE OUTPUTS
****************************************************

save "Processed_Data\table9_3_vaccination_unit_level.dta", replace

export excel using "Outputs\table9_3_vaccination_unit_level.xlsx", firstrow(variables) replace

****************************************************
* END
****************************************************