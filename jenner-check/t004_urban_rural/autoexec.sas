/* cap input rows for the captured run */
options obs=100;

/* Synthetic stand-ins for arf.ahrf2012 / arf.ahrf2015 (Area Resource File extracts;
   real ARF data is public HRSA reference data keyed by FIPS state/county, not
   patient-level data -- these rows are still fabricated small samples, not a real
   ARF extract). Variable names match the ARF's own naming convention used by the
   source script: f00011=FIPS state code, f00012=FIPS county code, f0002003/
   f0002013=Urban/Rural Continuum codes for the 2003 and 2013 ARF releases. */
libname arf "%sysfunc(pathname(work))";

data arf.ahrf2012;
	length f00011 $2 f00012 $3;
	input f00011 $ f00012 $ f0002003;
	datalines;
06 001 2
06 037 1
06 073 3
17 031 1
17 043 4
36 061 1
36 103 5
48 201 1
48 429 6
53 033 1
;
run;

data arf.ahrf2015;
	length f00011 $2 f00012 $3;
	input f00011 $ f00012 $ f0002013;
	datalines;
06 001 2
06 037 1
06 073 3
17 031 1
17 043 5
36 061 1
36 103 6
48 201 1
48 429 6
53 033 2
;
run;
