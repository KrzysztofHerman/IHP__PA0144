<Qucs Schematic 25.2.0>
<Properties>
  <View=-456,-408,2009,1043,0.898499,0,47>
  <Grid=10,10,1>
  <DataSet=small_signal_analysis.dat>
  <DataDisplay=small_signal_analysis.dpl>
  <OpenDisplay=0>
  <Script=input_matching.m>
  <RunScript=0>
  <showFrame=3>
  <FrameText0=Small Signal Analysis>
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
  <Pac P4 1 450 720 18 -26 0 1 "2" 1 "50 Ohm" 1 "0 dBm" 0 "1 MHz" 0 "26.85" 0 "true" 0>
  <Pac P3 1 160 720 18 -26 0 1 "1" 1 "50 Ohm" 1 "0 dBm" 0 "1 MHz" 0 "26.85" 0 "true" 0>
  <GND * 1 310 810 0 0 0 0>
  <Vdc V1 1 80 540 18 -26 0 1 "1.65V" 1>
  <INCLSCR INCLSCR1 1 100 50 -60 16 0 0 ".LIB cornerHBT.lib hbt_typ\n.LIB cornerRES.lib res_typ\n.LIB cornerCAP.lib cap_typ\n" 1 "" 0 "" 0>
  <NutmegEq NutmegEq1 1 100 840 -28 16 0 0 "SP1" 1 "s21=db(s_2_1)" 1>
  <.SP SP1 1 50 260 0 50 0 0 "lin" 1 "1 GHz" 1 "120 GHz" 1 "400" 1 "no" 0 "1" 0 "2" 0 "no" 0 "no" 0>
  <Vdc V3 1 280 750 18 -26 0 1 "2.6" 1>
  <Sub SUB1 1 310 580 30 -46 0 0 "PA0144.sch" 0>
</Components>
<Wires>
  <450 580 450 690 "" 0 0 0 "">
  <280 660 280 720 "" 0 0 0 "">
  <80 570 80 800 "" 0 0 0 "">
  <310 650 310 800 "" 0 0 0 "">
  <160 580 210 580 "" 0 0 0 "">
  <160 580 160 690 "" 0 0 0 "">
  <310 800 450 800 "" 0 0 0 "">
  <160 800 280 800 "" 0 0 0 "">
  <160 750 160 800 "" 0 0 0 "">
  <450 750 450 800 "" 0 0 0 "">
  <280 800 310 800 "" 0 0 0 "">
  <280 780 280 800 "" 0 0 0 "">
  <80 470 80 510 "Vcc" 30 450 8 "">
  <310 470 310 510 "" 0 0 0 "">
  <80 470 310 470 "" 0 0 0 "">
  <80 800 160 800 "" 0 0 0 "">
  <310 800 310 810 "" 0 0 0 "">
</Wires>
<Diagrams>
  <Rect 572 472 825 352 3 #c0c0c0 1 00 1 0 1e+10 1.2e+11 1 -70 10 13.6385 1 -1 0.2 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.s21" #0000ff 0 3 0 0 0>
	  <Mkr 6.00526e+10 426 -406 3 0 0>
  </Rect>
  <Tab 670 865 314 305 3 #c0c0c0 1 00 1 193 1 1 1 0 1 1 1 0 1 400 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.z_1_1" #0000ff 0 3 1 0 0>
	<"ngspice/ac.z_2_2" #0000ff 0 3 1 0 0>
  </Tab>
</Diagrams>
<Paintings>
</Paintings>
