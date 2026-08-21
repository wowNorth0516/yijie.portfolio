data finalmerge;
  length productName $50 size $200;
  input StateFIPS ProductCategory $ productName $ size $ UnitSize UnitsSold;
  datalines;
13 Soda:Cola Zip-Orange 12oz 1 4200
13 Soda:Cola Zip-Berry 12oz 1 3100
37 Soda:Cola Zip-Grape 12oz 1 2750
37 Soda:Cola Zip-Orange 12oz 1 5100
45 Soda:Cola Zip-Berry 12oz 1 3900
45 Soda:Cola Zip-Grape 12oz 1 2200
13 Soda:Cola Zip-Orange 20oz 3 1800
37 Energy MegaBoost 8oz 1 900
;
run;

proc sort data = finalmerge out = sort23;
  where (StateFIPS in (13,37,45)) and
        (ProductCategory eq "Soda:Cola") and
        (UnitSize eq 1);
  by productName;
run;

ods select table1of1.CrossTabFreqs table2of1.CrossTabFreqs ;
title "Activity 2.3";
title2 "Cross Tabulation of Single Unit Product Sales in Various States";
proc freq data = sort23 ;
  table productName*StateFIPS*size / format = comma13. ;
  weight UnitsSold;
run;
title;
