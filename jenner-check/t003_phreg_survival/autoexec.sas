/* cap input rows for the captured run */
options obs=100;

/* Synthetic stand-in for mort.cohort01_geo_allrace (real, restricted Medicare
   claims-derived cohort data in the source repo). All values below are
   fabricated small integers/flags -- no real beneficiary data. race_bg is
   kept numeric here (0-6), matching the covs datalines convention already
   used in the source script (analysis/mort_cohort01_models_ccisq.sas), and
   is purely a structural code -- no narrative "finding" is implied.
   mortality/censor are a synthetic Cox-model survival outcome: mortality is
   a fabricated time-to-event/censoring value in months, censor is 1 when
   the observation was censored (survived to end of synthetic follow-up)
   and 0 when the synthetic death event occurred, matching the source
   script's own MODEL statement (model mortality*censor(1) = ...). */
libname mort "%sysfunc(pathname(work))";

data mort.cohort01_geo_allrace;
	input race_bg age_begdx sex cc_diab cc_hyperl cc_hyp cc_str cc_ami cc_atf
		dual charlson mortality censor;
	age_begdx_sq = age_begdx*age_begdx;
	datalines;
0 78 2 1 0 0 0 0 0 0 1 24 0
0 82 1 1 1 0 1 0 0 1 2 36 1
0 74 2 0 0 0 0 0 0 0 0 48 1
0 90 1 1 1 1 1 1 1 1 3 12 0
1 69 2 0 0 1 0 0 0 0 1 40 1
1 85 1 1 1 0 0 1 0 0 2 18 0
1 80 2 1 0 0 1 0 1 1 2 30 1
2 76 1 0 1 0 0 0 0 0 1 44 1
2 88 2 1 1 1 1 1 1 0 3 8 0
2 71 1 0 0 0 0 0 0 0 0 46 1
3 83 2 1 1 0 0 1 0 1 2 20 0
3 79 1 1 0 1 0 0 0 0 1 32 1
4 86 2 0 1 0 1 0 1 0 2 26 1
4 73 1 0 0 0 0 0 0 0 0 42 1
5 91 2 1 1 1 1 1 1 1 3 6 0
5 77 1 1 0 0 0 0 0 0 1 38 1
6 84 2 1 1 0 1 0 1 0 2 22 0
6 68 1 0 0 0 0 0 0 0 0 45 1
6 89 2 1 1 1 1 1 1 1 3 10 0
0 81 1 1 1 0 0 0 1 0 1 28 1
1 75 2 0 1 0 0 0 0 0 1 39 1
2 87 1 1 0 1 1 1 0 1 2 15 0
;
run;
