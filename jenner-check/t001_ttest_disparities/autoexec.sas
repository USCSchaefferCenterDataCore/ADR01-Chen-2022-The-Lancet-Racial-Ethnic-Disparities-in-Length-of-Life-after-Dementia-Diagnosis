/* cap input rows for the captured run */
options obs=100;

/* Synthetic stand-in for mort.cohort01_geo_allrace (real, restricted Medicare
   claims-derived cohort data in the source repo). All values below are
   fabricated small integers/flags -- no real beneficiary data, no narrative
   "finding" implied. race_bg is purely a structural code, matching the
   repo's own $raceft format (1=Non-Hispanic White, 2=Black,
   4=Asian/Pacific Islander, 5=Hispanic, 6=American Indian/Alaska Native). */
libname mort "%sysfunc(pathname(work))";

data mort.cohort01_geo_allrace;
	length race_bg $1;
	input race_bg $ age_begdx female charlson cc_hyp cc_hyperl cc_ami cc_atf
		cc_diab cc_str cc_depsn cc_anxi dual urban;
	datalines;
1 78 1 1 1 0 0 0 1 0 0 1 0 1
1 82 0 2 1 1 0 1 1 0 1 0 1 1
1 74 1 0 0 0 0 0 0 0 0 0 0 0
1 90 0 3 1 1 1 1 1 1 1 1 1 0
1 69 1 1 1 0 0 0 0 0 0 1 0 1
1 85 0 2 1 1 0 0 1 0 0 0 1 1
2 80 1 2 1 0 0 1 1 0 1 1 1 1
2 76 0 1 0 1 0 0 1 0 0 0 0 0
2 88 1 3 1 1 1 1 1 1 1 0 1 1
2 71 0 0 0 0 0 0 0 0 0 0 0 1
2 83 1 2 1 1 0 0 1 1 0 1 1 0
4 79 0 1 1 0 0 0 0 0 0 0 0 1
4 86 1 2 0 1 0 1 1 0 1 0 1 1
4 73 0 0 0 0 0 0 0 0 0 0 0 0
4 91 1 3 1 1 1 0 1 1 0 1 1 1
5 77 1 1 0 0 0 0 1 0 0 1 0 1
5 84 0 2 1 1 0 1 1 0 0 0 1 0
5 68 1 0 0 0 0 0 0 0 0 0 0 1
5 89 0 3 1 1 1 1 1 1 1 1 1 1
6 81 1 1 1 0 0 0 0 0 1 0 0 0
6 75 0 1 0 1 0 0 1 0 0 0 0 1
6 87 1 2 1 0 0 1 1 1 0 1 1 1
;
run;
