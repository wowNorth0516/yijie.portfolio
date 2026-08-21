data finalmerge;
  length StateName $30 type $8 Flavor $30;
  format date date9.;
  input StateName $ type $ Flavor $ date date9. UnitsSold;
  datalines;
NorthCarolina Regular Cola 05AUG2016 1200
SouthCarolina Regular Cola 05AUG2016 900
NorthCarolina Regular Cola 12AUG2016 1300
SouthCarolina Regular Cola 12AUG2016 950
NorthCarolina Diet Cola 05AUG2016 700
SouthCarolina Diet Cola 05AUG2016 600
;
run;

ods exclude all;
ods output summary = summary55;
proc means data = finalmerge sum ;
   where (Flavor eq "Cola") and
         (month(date) eq 8);
    class type date statename;
    var unitsSold;
run;

proc sort data = summary55 out = sort55;
  by date type statename;
run;

proc transpose data = sort55
               out = activity55
               ;
  id StateName;
  by date type statename;
  var UnitsSold_sum;
run;

ods exclude none;
title "Activity 5.5";
title2 "North and South Carolina Sales in August";
proc print data = activity55 noobs;
run;
title;
