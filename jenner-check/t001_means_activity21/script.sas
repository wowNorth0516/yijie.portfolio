data finalmerge;
  attrib StateFIPS     format = BEST12.  label = 'State FIPS'
         ProductName   length = $50.     label = 'Beverage Name'
         ProductCategory length = $20.   label = 'Beverage Category'
         UnitSize      format = Best12.  label = 'Beverage Quantity'
         size          length = $200.    label = "Container Size"
         UnitsSold     format = Comma7.  label = 'Units Sold';
  input StateFIPS ProductCategory $ ProductName $ size $ UnitSize UnitsSold;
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

title "Activity 2.1";
title2 "Summary of Units Sold";
title3 "12oz Size Diet Products";
footnote "Minimum and maximum Sales are within any county for any week";
proc means data = finalmerge
           nonobs sum min max;
  where (StateFIPS in (13,37,45)) and
        (ProductCategory eq "Soda:Cola") and
        (UnitSize eq 1);
  class StateFIPS ProductName size UnitSize;
  var UnitsSold;
  label StateFIPS   = "StateFIPS"
        ProductName = "ProductName"
        size        = "Container Size"
        UnitSize    = "Container per Units";
run;
title;
footnote;
