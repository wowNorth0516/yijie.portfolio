data activity62;
  length Type $8 ProductName $50;
  format date date9.;
  input Type $ ProductName $ date date9. UnitsSold;
  Quarter = put(date,qtrr.);
  datalines;
Regular Zip-Orange 05JAN2016 120
Regular Zip-Orange 05APR2016 200
Regular Zip-Orange 05JUL2016 180
Regular Zip-Orange 05OCT2016 220
Diet Zip-Orange 05JAN2016 90
Diet Zip-Orange 05APR2016 100
Diet Zip-Orange 05JUL2016 95
Diet Zip-Orange 05OCT2016 110
Regular Zip-Berry 05JAN2016 150
Regular Zip-Berry 05APR2016 175
;
run;

title "Activity 6.2";
title2 "Quarterly Sales Summaries for 12 oz Single-Unit Products";
title3 "Maryland Only";
proc report data = activity62;
  column Type ProductName Quarter UnitsSold,(median sum min max);
  define Type / group;
  define ProductName / group;
  define quarter    /group order = data;
  define UnitsSold / analysis '';
  define median / 'Median weekly sales';
  define sum   / 'Total Sales';
  define min  /  'Lowest Weekly Sales' ;
  define max / 'Highest Weekly Sales';
  break after productName / summarize ;
  compute quarter;
    if quarter eq '' then ProductName = '';
    if quarter eq '' then Type = '';
  endcomp;
run;
title;
