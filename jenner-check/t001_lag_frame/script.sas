data Florida;
input weekend :mmddyy10. asofdate :mmddyy10. COVID_19Deaths AllcauseDeaths PercentExpectedDeaths PneumoniaDeaths InfluenzaDeaths;
format weekend asofdate mmddyy10.;
datalines;
04/04/2020 04/08/2020 20 900 80 60 30
04/04/2020 04/15/2020 60 1500 95 90 40
04/04/2020 04/29/2020 80 1700 100 100 45
04/04/2020 06/10/2020 90 1800 102 110 50
04/11/2020 04/15/2020 25 800 70 55 25
04/11/2020 04/22/2020 70 1550 92 85 35
04/11/2020 05/06/2020 95 1750 99 105 44
04/11/2020 06/10/2020 99 1820 101 112 49
04/18/2020 04/22/2020 22 850 72 58 27
04/18/2020 05/06/2020 75 1600 93 88 38
04/18/2020 06/10/2020 98 1790 100 110 48
;
run;

proc sql;
create table weeks as
select weekend as endWeek,asofdate,COVID_19Deaths,AllcauseDeaths,PercentExpectedDeaths,PneumoniaDeaths,InfluenzaDeaths
from Florida
order by endWeek descending,asofdate descending
;
quit;
data daysList;
do i = 1 to 184 ;
day = mdy(3,27,2020) + i;
output;
end;
format day mmddyy10. ;
run;
proc sql;
create table daysObs as
select i as index,day,endWeek,asofDate,asofDate - endWeek as lag,allCauseDeaths,PercentExpectedDeaths
from daysList as r1
left join
weeks as r2
on r1.day = r2.endWeek
order by day,asofDAte
;
quit;
proc print data=daysObs(where=(not missing(endWeek))); run;
