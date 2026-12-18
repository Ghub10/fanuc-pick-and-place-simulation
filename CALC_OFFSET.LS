/PROG  CALC_OFFSET
/ATTR
COMMENT		= "Pallet offset";
DEFAULT_GROUP	= *,*,*,*,*;
/MN
   1:  PR[2:Stack offset]=PR[2:Stack offset]-PR[2:Stack offset] ;
   2:  R[2:Column]=R[1:Count] MOD 3 ;
   3:  R[3:Layer]=R[1:Count] DIV 3 ;
   4:  PR[2,1:Stack offset]=R[2:Column]*60 ;
   5:  PR[2,3:Stack offset]=R[3:Layer]*40 ;
/POS
/END
