<Qucs Schematic 25.2.0>
<Properties>
  <View=-375,-238,1810,1003,1.01371,0,0>
  <Grid=10,10,1>
  <DataSet=stability.dat>
  <DataDisplay=stability.dpl>
  <OpenDisplay=0>
  <Script=input_matching.m>
  <RunScript=0>
  <showFrame=3>
  <FrameText0=Stability Analysis>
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
  <NutmegEq NutmegEq1 1 100 890 -28 16 0 0 "SP1" 1 "k=(1 - abs(s_1_1)^2 - abs(s_2_2)^2 + abs(s_1_1 * s_2_2 - s_1_2 * s_2_1)^2) / (2 * abs(s_1_2 * s_2_1))\n" 1>
  <Pac P4 1 820 630 18 -26 0 1 "2" 1 "50 Ohm" 1 "0 dBm" 0 "1 MHz" 0 "26.85" 0 "true" 0>
  <Pac P3 1 530 630 18 -26 0 1 "1" 1 "50 Ohm" 1 "0 dBm" 0 "1 MHz" 0 "26.85" 0 "true" 0>
  <GND * 1 680 720 0 0 0 0>
  <Vdc V1 1 450 450 18 -26 0 1 "1.65V" 1>
  <INCLSCR INCLSCR1 1 100 50 -60 16 0 0 ".LIB cornerHBT.lib hbt_typ\n.LIB cornerRES.lib res_typ\n.LIB cornerCAP.lib cap_typ\n" 1 "" 0 "" 0>
  <.SP SP1 1 50 260 0 50 0 0 "lin" 1 "1 GHz" 1 "120 GHz" 1 "200" 1 "no" 0 "1" 0 "2" 0 "no" 0 "no" 0>
  <NutmegEq NutmegEq2 1 80 480 -28 17 0 0 "ALL" 1 "Vb=xsub1.Vb" 1>
  <Vdc V3 1 650 660 18 -26 0 1 "2.6" 1>
  <Sub SUB1 1 680 490 30 -46 0 0 "PA0144.sch" 0>
</Components>
<Wires>
  <820 490 820 600 "" 0 0 0 "">
  <650 570 650 630 "" 0 0 0 "">
  <450 480 450 710 "" 0 0 0 "">
  <680 560 680 710 "" 0 0 0 "">
  <530 490 580 490 "" 0 0 0 "">
  <530 490 530 600 "" 0 0 0 "">
  <680 710 820 710 "" 0 0 0 "">
  <530 710 650 710 "" 0 0 0 "">
  <530 660 530 710 "" 0 0 0 "">
  <820 660 820 710 "" 0 0 0 "">
  <650 710 680 710 "" 0 0 0 "">
  <650 690 650 710 "" 0 0 0 "">
  <450 380 450 420 "Vcc" 400 360 8 "">
  <680 380 680 420 "" 0 0 0 "">
  <450 380 680 380 "" 0 0 0 "">
  <450 710 530 710 "" 0 0 0 "">
  <680 710 680 720 "" 0 0 0 "">
</Wires>
<Diagrams>
  <Rect 800 348 634 298 3 #c0c0c0 1 01 1 0 2e+10 1.2e+11 1 0.1 1 1000 1 -1 0.5 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.k" #0000ff 1 3 0 0 0>
	  <Mkr 6.0201e+10 368 -197 3 0 0>
  </Rect>
  <Tab 50 639 169 69 3 #c0c0c0 1 00 1 0 1 1 1 0 1 1 1 0 1 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/vb" #0000ff 0 3 1 0 0>
  </Tab>
</Diagrams>
<Paintings>
</Paintings>
