/PROG  PICK_PLACE
/ATTR
COMMENT		= "Pick and place";
DEFAULT_GROUP	= 1,*,*,*,*;
/MN
   1:  UFRAME_NUM=1 ;
   2:  UTOOL_NUM=1 ;
   3:  R[1:Count]=0 ;
   4:  J P[1:Home] 50% FINE ;
   5:  LBL[10] ;
   6:  WAIT DI[101:Part present]=ON ;
   7:  J P[2:Above pick] 50% CNT50 ;
   8:  L P[3:Pick] 200mm/sec FINE ;
   9:  RO[1:Gripper]=ON ;
  10:  WAIT .50(sec) ;
  11:  L P[2:Above pick] 500mm/sec CNT50 ;
  12:  CALL CALC_OFFSET ;
  13:  J P[4:Above place] 50% CNT50 Offset,PR[2:Stack offset] ;
  14:  L P[5:Place] 200mm/sec FINE Offset,PR[2:Stack offset] ;
  15:  RO[1:Gripper]=OFF ;
  16:  WAIT .50(sec) ;
  17:  L P[4:Above place] 500mm/sec CNT50 Offset,PR[2:Stack offset] ;
  18:  R[1:Count]=R[1:Count]+1 ;
  19:  IF R[1:Count]<6,JMP LBL[10] ;
  20:  J P[1:Home] 50% FINE ;
/POS
P[1:"Home"]{
   GP1:
	UF : 1, UT : 1,		CONFIG : 'N U T, 0, 0, 0',
	X =     0.000  mm,	Y =     0.000  mm,	Z =   262.000  mm,
	W =  180.000 deg,	P =    0.000 deg,	R =    0.000 deg
};
P[2:"Above pick"]{
   GP1:
	UF : 1, UT : 1,		CONFIG : 'N U T, 0, 0, 0',
	X =  -260.000  mm,	Y =     0.000  mm,	Z =   140.000  mm,
	W =  180.000 deg,	P =    0.000 deg,	R =    0.000 deg
};
P[3:"Pick"]{
   GP1:
	UF : 1, UT : 1,		CONFIG : 'N U T, 0, 0, 0',
	X =  -260.000  mm,	Y =     0.000  mm,	Z =    40.000  mm,
	W =  180.000 deg,	P =    0.000 deg,	R =    0.000 deg
};
P[4:"Above place"]{
   GP1:
	UF : 1, UT : 1,		CONFIG : 'N U T, 0, 0, 0',
	X =   220.000  mm,	Y =     0.000  mm,	Z =   170.000  mm,
	W =  180.000 deg,	P =    0.000 deg,	R =    0.000 deg
};
P[5:"Place"]{
   GP1:
	UF : 1, UT : 1,		CONFIG : 'N U T, 0, 0, 0',
	X =   220.000  mm,	Y =     0.000  mm,	Z =    40.000  mm,
	W =  180.000 deg,	P =    0.000 deg,	R =    0.000 deg
};
/END
