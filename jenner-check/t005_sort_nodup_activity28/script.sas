data data28;
  length productName $50 type $8 ProductCategory $20 ProductSubcategory $30 Flavor $30 size $200 Container $6;
  input productName $ type $ ProductCategory $ ProductSubcategory $ Flavor $ size $ Container $;
  datalines;
Zip-Orange Regular SodaCola Cola Orange 12oz Can
Zip-Orange Regular SodaCola Cola Orange 12oz Can
Zip-Berry Regular SodaCola Cola Berry 12oz Can
Zip-Grape Diet SodaCola Cola Grape 12oz Can
Zip-Grape Diet SodaCola Cola Grape 12oz Can
MegaBoost Regular Energy Energy Citrus 8oz Bottle
;
run;

proc sort data = data28 out = sort28 nodup;
  by ProductCategory ProductSubcategory productName type container Flavor size ;
run;

title "Optional Activity";
title2 "Product Information and Categorization";
proc print data = sort28 noobs;
  var productName type ProductCategory ProductSubcategory Flavor size Container;
run;
title;
