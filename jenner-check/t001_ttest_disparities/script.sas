/*********************************************************************************************/
title1 'Cohort Analysis';

* Author: PF;
* Purpose: Running t-test on covariates by race;

/* Jenner-check adaptation note (source analysis/RR_ttest.sas from
   USCSchaefferCenterDataCore/ADR01-Chen-2022-The-Lancet-Racial-Ethnic-Disparities-in-Length-of-Life-after-Dementia-Diagnosis).
   The percent-ttest macro and its logic are unchanged below. mort.cohort01_geo_allrace (real,
   restricted Medicare claims-derived cohort data in the source repo) is replaced with a small
   synthetic dataset built in autoexec.sas using the same variable shapes. race_bg here is a
   purely structural coded field, matching the repo's own dollar-raceft format (1=Non-Hispanic
   White, 2=Black, 4=Asian/Pacific Islander, 5=Hispanic, 6=American Indian/Alaska Native) -- no
   narrative finding is implied or fabricated, values are arbitrary small integers and flags.
   The covariate call list is trimmed from the original 13 covariates down to 1 below (still
   exercising every race_bg comparison arm of the macro, four PROC TTEST calls) to fit the
   hosted anonymous-tier execution budget. The macro body itself is unchanged. */
/*********************************************************************************************/

options compress=yes nocenter ls=150 ps=200 errors=5 mprint merror
	mergenoby=warn varlenchk=warn dkricond=error dkrocond=error msglevel=i;
/*********************************************************************************************/

/* t-test */
%macro ttest(cov);
proc ttest data=mort.cohort01_geo_allrace;
	where race_bg in("1","2");
	class race_bg;
	var &cov.;
run;

proc ttest data=mort.cohort01_geo_allrace;
	where race_bg in("1","4");
	class race_bg;
	var &cov.;
run;

proc ttest data=mort.cohort01_geo_allrace;
	where race_bg in("1","5");
	class race_bg;
	var &cov.;
run;

proc ttest data=mort.cohort01_geo_allrace;
	where race_bg in("1","6");
	class race_bg;
	var &cov.;
run;
%mend;

%ttest(age_begdx);
