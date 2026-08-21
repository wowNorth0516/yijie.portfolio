/* character concatenation + input() date reconstruction, adapted from the
   OtherNorth infile step (SASproject/FinalYangY.sas) -- inline datalines
   replace the original external RawData fileref so the bundle is
   self-contained */
data OtherNorth(drop = date1);
  infile datalines dlm = '2C'x DSD;
  input StateFIPS CountyFIPS Code: $13. Date1: $quote20. UnitsSold: ;
  Date = input(Date1,ANYDTDTE20.);
  format Date date9.;
  datalines;
11,31,NonSodaLemon,"01/15/2016",120
24,33,NutriWaterGrp,"02/20/2016",85
51,59,NonSodaOrange,"03/05/2016",210
;
run;

title "OtherNorth-style date reconstruction";
title2 "Adapted from FinalYangY.sas raw infile parsing";
proc print data = OtherNorth noobs;
run;
title;
