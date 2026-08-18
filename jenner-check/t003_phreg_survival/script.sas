/*********************************************************************************************/
title1 'Cohort Analysis';

* Author: PF;
* Purpose: Running cohort models with CCI ;
* Input: cohort01_geo_allrace;
* Output:	;

/* Jenner-check adaptation note. Source: analysis/mort_cohort01_models_ccisq.sas from
   USCSchaefferCenterDataCore/ADR01-Chen-2022-The-Lancet-Racial-Ethnic-Disparities-in-Length-of-Life-after-Dementia-Diagnosis.
   The source script runs several PROC PHREG (Cox proportional-hazards) models over
   mort.cohort01_geo_allrace, which is real, restricted Medicare claims-derived cohort data.
   That dataset is replaced here with a small synthetic dataset (autoexec.sas) built to the
   same variable shapes, with race_bg kept as the repo's own numeric coded values (matching
   the covs datalines convention already used in the source script). This bundle carries the
   first (unstratified, race-adjusted) PROC PHREG model plus its BASELINE covariate-survival
   step verbatim from the source; the two later by-race/by-sex stratified model blocks are
   left out only to keep the run inside the hosted anonymous-tier time budget -- the PHREG
   MODEL statement, CLASS statement, and BASELINE statement below are unchanged from the
   source repo. mortality/censor are synthetic survival-analysis outcomes (not real events). */
/*********************************************************************************************/

options compress=yes nocenter ls=150 ps=200 errors=5 mprint merror
	mergenoby=warn varlenchk=warn dkricond=error dkrocond=error msglevel=i;
/*********************************************************************************************/

ods graphics on;
options obs=max;
proc format;
	value mortalitycat
		1="survived"
		2="died"
		3="left samp";
	value dxcat
		1="unspec"
		2="nonad"
		3="ad";
	value raceft
		0="3. Unknown"
		1="1. Non-Hispanic White"
		2="5. Black"
		3="2. Other"
		4="6. Asian/Pacific Islander"
		5="4. Hispanic"
		6="7. American Indian/Alaska Native"
		7="8. All Races";
	value $sexft
		"1"="Male"
		"2"="Female";
	value agegroup
		67-<76 = "1. <=75"
		76-<81  = "2. 76-80"
		81-<86 = "3. 81-85"
		86-high = "4. 86+";
run;

data cohort01_ccisq;
	set mort.cohort01_geo_allrace;
	charlsonsq=charlson*charlson;
run;

data covs;
format race_bg raceft. sex $sexft.;
input race_bg age_begdx age_begdx_sq sex cc_diab cc_hyperl cc_hyp cc_str cc_ami cc_atf
dual  charlson charlsonsq lis;
datalines;
0 82 6724 2 1 1 1 0 0 0 0 0 1 1 0
1 82 6724 2 1 1 1 0 0 0 0 0 1 1 0
2 82 6724 2 1 1 1 0 0 0 0 0 1 1 0
3 82 6724 2 1 1 1 0 0 0 0 0 1 1 0
4 82 6724 2 1 1 1 0 0 0 0 0 1 1 0
5 82 6724 2 1 1 1 0 0 0 0 0 1 1 0
6 82 6724 2 1 1 1 0 0 0 0 0 1 1 0
;
run;

* By race adjusting for age, cmd, dual/, Charlson;
ods output parameterestimates=byrace_ccisq;
proc phreg data = cohort01_ccisq plots(overlay)=(survival);
	format race_bg raceft. sex $sexft.;
	class race_bg (desc) sex cc_hyp (desc) cc_hyperl (desc) cc_ami (desc)
	cc_atf (desc) cc_str (desc) cc_diab (desc) dual(desc)  ;
	model mortality*censor(1) = race_bg age_begdx age_begdx_sq sex cc_hyp cc_hyperl cc_ami cc_atf cc_str cc_diab dual  charlson charlsonsq/ risklimit;
	baseline covariates=covs out=survival_ccisq survival=s lower=s_lower upper=s_upper/ rowid=race_bg;
run;

proc print data=byrace_ccisq noobs;
	var Parameter ClassVal0 Estimate StdErr ProbChiSq HazardRatio;
run;
