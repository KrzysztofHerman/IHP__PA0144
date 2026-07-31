<Qucs Schematic 25.2.0>
<Properties>
  <View=-310,-407,2319,1058,1.01194,85,292>
  <Grid=10,10,1>
  <DataSet=transient_analysis.dat>
  <DataDisplay=transient_analysis.dpl>
  <OpenDisplay=0>
  <Script=transient_analysis.m>
  <RunScript=0>
  <showFrame=3>
  <FrameText0=Transient Analysis>
  <FrameText1=Drawn By: K. Herman>
  <FrameText2=Date:>
  <FrameText3=Revision:>
</Properties>
<Symbol>
  <.ID -20 -16 SUB>
  <Line -20 20 40 0 #000080 2 1>
  <Line 20 20 0 -40 #000080 2 1>
  <Line -20 -20 40 0 #000080 2 1>
  <Line -20 20 0 -40 #000080 2 1>
</Symbol>
<Components>
  <.DC DC1 1 50 180 0 31 0 0 "26.85" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "no" 0 "150" 0 "no" 0 "none" 0 "CroutLU" 0>
  <GND * 1 320 950 0 0 0 0>
  <Vdc V1 1 90 680 18 -26 0 1 "1.65V" 1>
  <INCLSCR INCLSCR1 1 100 50 -60 16 0 0 ".LIB cornerHBT.lib hbt_typ\n.LIB cornerRES.lib res_typ\n.LIB cornerCAP.lib cap_typ\n" 1 "" 0 "" 0>
  <Vdc V3 1 290 890 18 -26 0 1 "2.6" 1>
  <Sub SUB1 1 320 720 30 -46 0 0 "PA0144.sch" 0>
  <R R1 1 460 860 15 -26 0 1 "50" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <R R2 1 170 780 15 -26 0 1 "50" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <Vac V4 1 170 860 18 -26 0 1 "10m" 1 "60 GHZ" 0 "0" 0 "0" 0 "0" 0 "0" 0>
  <.TR TR1 1 50 250 0 50 0 0 "lin" 1 "0" 1 "500p" 1 "1000" 0 "Trapezoidal" 0 "2" 0 "1 ns" 0 "1e-16" 0 "150" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "26.85" 0 "1e-3" 0 "1e-6" 0 "1" 0 "CroutLU" 0 "no" 0 "yes" 0 "0" 0>
</Components>
<Wires>
  <460 720 460 830 "" 0 0 0 "">
  <290 800 290 860 "" 0 0 0 "">
  <90 710 90 940 "" 0 0 0 "">
  <320 790 320 940 "" 0 0 0 "">
  <170 720 220 720 "Vin" 210 690 9 "">
  <170 720 170 750 "" 0 0 0 "">
  <320 940 460 940 "" 0 0 0 "">
  <170 940 290 940 "" 0 0 0 "">
  <170 890 170 940 "" 0 0 0 "">
  <460 890 460 940 "" 0 0 0 "">
  <290 940 320 940 "" 0 0 0 "">
  <290 920 290 940 "" 0 0 0 "">
  <90 610 90 650 "Vcc" 40 590 8 "">
  <320 610 320 650 "" 0 0 0 "">
  <90 610 320 610 "" 0 0 0 "">
  <90 940 170 940 "" 0 0 0 "">
  <320 940 320 950 "" 0 0 0 "">
  <170 810 170 830 "" 0 0 0 "">
  <460 720 460 720 "vout" 490 690 0 "">
</Wires>
<Diagrams>
  <Rect 386 531 1065 351 3 #c0c0c0 1 00 1 0 5e-11 5e-10 1 -0.02 0.01 0.02 1 -1 0.5 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/tran.v(vin)" #1a5fb4 2 3 0 0 0>
	<"ngspice/tran.v(vout)" #813d9c 2 3 0 0 0>
  </Rect>
</Diagrams>
<Paintings>
</Paintings>
