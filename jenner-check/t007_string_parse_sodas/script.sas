/* string-parsing pipeline (scan/compress/catx), adapted from the
   sodas1 -> sodas2 steps in SASproject/FinalYangY.sas. Inline
   datalines replace the original Sodas.csv infile so the bundle is
   self-contained. */
data sodas1;
  length Flavor $20 _size $23;
  input Number Flavor $ _size $ ;
  datalines;
1 Orange 12_OZ_CAN_(12)
2 Berry 20_OZ_BOTTLE_(6)
3 Grape 12_OZ_CAN_(24)
;
run;

data sodas2(drop = _size size1 size2 unit1);
  set sodas1;
  attrib Number label = "Product Number"
         Flavor label = "Flavor"
         size   label = "Product Size per container"
         unit   label = "product quantity"
         container label = "product container";
  size1     = scan(_size,1,'_');
  size2     = scan(_size,2,'_');
  container = scan(_size,3,'_');
  unit1     = compress(scan(_size,4,'_'),'()');
  size      = catx(" ",size1,size2);
  unit      = compress(unit1);
run;

title "Sodas string-parsing pipeline";
title2 "Adapted from FinalYangY.sas sodas1/sodas2 steps";
proc print data = sodas2 noobs;
  var Number Flavor size container unit;
run;
title;
