data daysRecalled;
input lag propMax;
datalines;
4 0.45
4 0.50
5 0.52
8 0.60
11 0.70
11 0.68
14 0.78
18 0.84
18 0.82
21 0.88
25 0.93
25 0.91
32 0.95
40 0.97
46 0.98
53 0.99
60 0.995
67 1.0
74 1.0
80 1.0
;
run;
ods select ANOVA ParameterEstimates SplineKnots;
proc glmselect data=daysRecalled;
effect spl = spline(lag/ details naturalcubic basis=tpf(noint)
knotmethod=percentilelist(5 27.5 50 72.5 95));
model propMax = spl / selection=none;
output out=SplineOut predicted=Fit;
quit;
