<Qucs Schematic 25.2.0>
<Properties>
  <View=1078,-287,3186,841,1.05376,6,0>
  <Grid=10,10,1>
  <DataSet=harmonic_balance.dat>
  <DataDisplay=harmonic_balance.dpl>
  <OpenDisplay=0>
  <Script=harmonic_balance.m>
  <RunScript=0>
  <showFrame=0>
  <FrameText0=Title>
  <FrameText1=Drawn By:>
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
  <IProbe Pr2 1 1320 420 16 -26 0 1>
  <IProbe Pr3 1 1880 380 -26 16 0 0>
  <R R3 1 1320 490 15 -26 0 1 "50 Ohm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <Iac I1 1 1320 560 20 -26 0 1 "y" 1 "50e9" 0 "0" 0 "0" 0 "0" 0 "0" 0>
  <.SW SW1 0 1280 -50 0 50 0 0 "HB1" 1 "lin" 1 "y" 1 "0.001" 1 "0.005" 1 "50" 1>
  <GND * 1 1670 610 0 0 0 0>
  <Vdc V1 1 1440 530 18 -26 0 1 "1.65V" 1>
  <SpicePar SpicePar2 1 1500 180 -28 16 0 0 "x=1" 1>
  <Sub SUB1 1 1670 380 30 -46 0 0 "PA0144.sch" 0>
  <Vdc V2 1 1640 550 18 -26 0 1 "2.6" 1>
  <.HB HB1 1 1450 -50 0 50 0 0 "1 GHz" 0 "5" 1 "1 pA" 0 "1 uV" 0 "0.001" 0 "150" 0>
  <INCLSCR INCLSCR1 1 1190 -210 -60 16 0 0 ".LIB /home/herman/IHP-Open-PDK/ihp-sg13g2/libs.tech/xyce/models/cornerHBT.lib hbt_typ\n.LIB /home/herman/IHP-Open-PDK/ihp-sg13g2/libs.tech/xyce/models/cornerRES.lib res_typ\n.LIB /home/herman/IHP-Open-PDK/ihp-sg13g2/libs.tech/xyce/models/cornerCAP.lib cap_typ\n" 1 "" 0 "" 0>
  <R R2 1 1930 480 15 -26 0 1 "50" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "US" 0>
  <SpicePar SpicePar1 1 1390 180 -28 16 0 0 "y=0.01" 1>
</Components>
<Wires>
  <1810 380 1850 380 "" 0 0 0 "">
  <1930 380 1930 450 "" 0 0 0 "">
  <1320 450 1320 460 "" 0 0 0 "">
  <1910 380 1930 380 "" 0 0 0 "">
  <1320 590 1320 600 "" 0 0 0 "">
  <1640 460 1640 520 "" 0 0 0 "">
  <1440 560 1440 600 "" 0 0 0 "">
  <1640 600 1670 600 "" 0 0 0 "">
  <1640 580 1640 600 "" 0 0 0 "">
  <1440 270 1440 500 "Vcc" 1390 250 46 "">
  <1670 270 1670 310 "" 0 0 0 "">
  <1440 270 1670 270 "" 0 0 0 "">
  <1440 600 1640 600 "" 0 0 0 "">
  <1320 520 1320 530 "" 0 0 0 "">
  <1320 380 1320 390 "" 0 0 0 "">
  <1320 380 1570 380 "" 0 0 0 "">
  <1320 600 1440 600 "" 0 0 0 "">
  <1670 600 1930 600 "" 0 0 0 "">
  <1670 450 1670 600 "" 0 0 0 "">
  <1670 600 1670 610 "" 0 0 0 "">
  <1930 510 1930 600 "" 0 0 0 "">
  <1320 390 1320 390 "Vin" 1310 290 0 "">
  <1930 380 1930 380 "Vout" 1960 330 0 "">
</Wires>
<Diagrams>
  <Rect 2060 630 240 160 3 #c0c0c0 1 00 1 -2.5e+11 1e+11 2.5e+11 1 -0.468251 2 5.15076 1 -1 1 1 315 0 225 1 0 0 "" "" "">
	<"xyce/V(VIN)" #0000ff 0 3 0 6 0>
  </Rect>
  <Rect 2260 152 567 302 3 #c0c0c0 1 00 1 -5e+09 2e+09 5e+09 1 -4.15469e-05 0.0002 0.0004 1 -1 1 1 315 0 225 1 1 0 "" "" "">
	<"xyce/I(PR3)" #0000ff 0 3 0 6 0>
  </Rect>
  <Rect 2370 610 240 160 3 #c0c0c0 1 00 1 -5e+09 2e+09 5e+09 1 -6.36796e-05 0.0005 0.000699674 1 -1 1 1 315 0 225 1 0 0 "" "" "">
	<"xyce/V(VOUT)" #0000ff 0 3 0 6 0>
  </Rect>
  <Tab 2660 712 480 482 3 #c0c0c0 1 00 1 0 1 1 1 0 1 1 1 0 1 176 315 0 225 1 0 0 "" "" "">
	<"xyce/I(PR2)" #0000ff 0 3 1 0 0>
	<"xyce/V(VIN)" #0000ff 0 3 0 0 0>
  </Tab>
</Diagrams>
<Paintings>
</Paintings>
