<Qucs Schematic 25.2.0>
<Properties>
  <View=-221,-4,1713,1025,1.13703,0,0>
  <Grid=10,10,1>
  <DataSet=harmonic_balance.dat>
  <DataDisplay=harmonic_balance.dpl>
  <OpenDisplay=0>
  <Script=harmonic_balance.m>
  <RunScript=0>
  <showFrame=3>
  <FrameText0=Harmonic Balance Analysis>
  <FrameText1=Drawn By:K. Herman>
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
  <IProbe Pr2 1 60 770 16 -26 0 1>
  <IProbe Pr3 1 620 730 -26 16 0 0>
  <R R3 1 60 840 15 -26 0 1 "50 Ohm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <.SW SW1 0 50 170 0 50 0 0 "HB1" 1 "lin" 1 "y" 1 "0.001" 1 "0.005" 1 "50" 1>
  <GND * 1 410 960 0 0 0 0>
  <Vdc V1 1 180 880 18 -26 0 1 "1.65V" 1>
  <Sub SUB1 1 410 730 30 -46 0 0 "PA0144.sch" 0>
  <Vdc V2 1 380 900 18 -26 0 1 "2.6" 1>
  <INCLSCR INCLSCR1 1 100 50 -60 16 0 0 ".LIB /home/herman/IHP-Open-PDK/ihp-sg13g2/libs.tech/xyce/models/cornerHBT.lib hbt_typ\n.LIB /home/herman/IHP-Open-PDK/ihp-sg13g2/libs.tech/xyce/models/cornerRES.lib res_typ\n.LIB /home/herman/IHP-Open-PDK/ihp-sg13g2/libs.tech/xyce/models/cornerCAP.lib cap_typ\n" 1 "" 0 "" 0>
  <R R2 1 670 830 15 -26 0 1 "50" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "US" 0>
  <.HB HB1 1 180 170 0 50 0 0 "60 GHz" 0 "5" 1 "1 pA" 0 "1 uV" 0 "0.001" 0 "150" 0>
  <Iac I1 1 60 910 20 -26 0 1 "y" 1 "60e9" 0 "0" 0 "0" 0 "0" 0 "0" 0>
  <SpicePar SpicePar1 1 80 390 -28 16 0 0 "y=0.02" 1>
</Components>
<Wires>
  <550 730 590 730 "" 0 0 0 "">
  <670 730 670 800 "" 0 0 0 "">
  <60 800 60 810 "" 0 0 0 "">
  <650 730 670 730 "" 0 0 0 "">
  <60 940 60 950 "" 0 0 0 "">
  <380 810 380 870 "" 0 0 0 "">
  <180 910 180 950 "" 0 0 0 "">
  <380 950 410 950 "" 0 0 0 "">
  <380 930 380 950 "" 0 0 0 "">
  <180 620 180 850 "Vcc" 130 600 46 "">
  <410 620 410 660 "" 0 0 0 "">
  <180 620 410 620 "" 0 0 0 "">
  <180 950 380 950 "" 0 0 0 "">
  <60 870 60 880 "" 0 0 0 "">
  <60 730 60 740 "" 0 0 0 "">
  <60 730 310 730 "" 0 0 0 "">
  <60 950 180 950 "" 0 0 0 "">
  <410 950 670 950 "" 0 0 0 "">
  <410 800 410 950 "" 0 0 0 "">
  <410 950 410 960 "" 0 0 0 "">
  <670 860 670 950 "" 0 0 0 "">
  <60 740 60 740 "Vin" 50 640 0 "">
  <670 730 670 730 "Vout" 690 690 0 "">
</Wires>
<Diagrams>
  <Rect 695 520 742 330 3 #c0c0c0 1 00 1 -3e+11 5e+10 3e+11 1 nan 0.002 0.01 1 -1 0.5 1 315 0 225 1 1 0 "" "" "">
	<"xyce/I(PR3)" #0000ff 0 3 0 6 0>
	<"xyce/I(PR2)" #ff0000 1 3 0 6 0>
  </Rect>
  <Tab 930 831 502 241 3 #c0c0c0 1 00 1 0 1 1 1 0 1 1 1 0 1 176 315 0 225 1 0 0 "" "" "">
	<"xyce/I(PR2)" #0000ff 0 3 1 0 0>
	<"xyce/V(VIN)" #0000ff 0 3 0 0 0>
  </Tab>
</Diagrams>
<Paintings>
</Paintings>
