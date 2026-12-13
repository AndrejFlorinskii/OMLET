within OMLET.Examples;
model Three_maschine_scheme
  Real delta_G1_G2, delta_G1_G3, delta_G2_G3 "Mutual angles";

  parameter Boolean globalDisplay_U = true;
  parameter Boolean globalDisplay_S = true;

  Basic.Generators.SM_with_exciter_and_AVR_SD G1(
    Pg=360,
    Ut=11,
    Pnom=360,
    Ugnom=10.5,
    Sbaz=sysData.Sbaz,
    Xd_p=2.07,
    Xq_p=1.35,
    Xs_p=0.22,
    X1d_p=0.509,
    X2q_p=0.36,
    X2d_p=0.33,
    Tj_p=13.251,
    Td0=5.45,
    TregOff=9,
    Kemax=2.5,
    Kemin=0,
    K0u=20,
    Uforc=0.85,
    Udeforc=0.95,
    Tforcedelay=0.1,
    Tokp=0.1,
    cosfi_nom=0.85,
    n_gen=1,
    fbaz=sysData.fbaz,
    pq_table=OMLET.Data.PQ_without_limits,
    Te=0.04,
    selfExcitation=false,
    Kd=0,
    Kig_exc=0,
    Kif_exc=0,
    Ku_exc=1,
    Q_limit_cond=true,
    T2d0_p=0.04,
    T2q0_p=0.5) annotation (Placement(transformation(
        extent={{-27,-19},{27,19}},
        rotation=180,
        origin={177,73})));
  Basic.Generators.SM_with_exciter_and_AVR_SD G2(
    Pg=880,
    Ut=20.15,
    Pnom=880,
    Ugnom=20,
    Sbaz=sysData.Sbaz,
    Xd_p=1.555,
    Xq_p=1.555,
    Xs_p=0.12,
    X1d_p=0.213,
    X2q_p=0.199,
    X2d_p=0.138,
    Tj_p=12.231,
    Td0=7,
    TregOff=9,
    Kemax=2.5,
    Kemin=0,
    K0u=20,
    Uforc=0.85,
    Udeforc=0.95,
    Tforcedelay=0.1,
    Tokp=0.1,
    cosfi_nom=0.85,
    fbaz=sysData.fbaz,
    pq_table=OMLET.Data.PQ_without_limits,
    Te=0.1,
    selfExcitation=false,
    Kd=0,
    Kig_exc=0,
    Kif_exc=0,
    Ku_exc=1,
    T2d0_p=0.04,
    T2q0_p=0.5,
    Q_limit_cond=true)                           annotation (Placement(
        transformation(
        extent={{-24,-16},{24,16}},
        rotation=180,
        origin={176,-60})));
  Basic.Generators.Infinite_bus_simple G3(
    Ut=750,
    X1d_p=0.006,
    Mtmax=1.1,
    Mtmin=-1.1,
    Sbaz=sysData.Sbaz,
    fbaz=sysData.fbaz,
    Qmax=5000,
    Qmin=-5000,
    cosfi_nom=0.85,
    Pnom=100000,
    Ugnom=750,
    Tj_p=100,
    TregOff=9)
    annotation (Placement(transformation(extent={{-206,54},{-172,88}})));
  Basic.Buses.Bus bus(busNumber=19, Unom=20)
    annotation (Placement(transformation(extent={{76,-72},{92,-42}})));
  Basic.Buses.Bus bus1(busNumber=17, Unom=20)
    annotation (Placement(transformation(extent={{126,-72},{142,-42}})));
  Basic.Buses.Bus bus2(busNumber=2, Unom=750)
    annotation (Placement(transformation(extent={{44,-74},{60,-44}})));
  Basic.Buses.Bus bus3(busNumber=3, Unom=750)
    annotation (Placement(transformation(extent={{10,-74},{26,-44}})));
  Basic.Buses.Bus bus5(busNumber=5, Unom=10)
    annotation (Placement(transformation(extent={{50,-24},{66,6}})));
  Basic.Buses.Bus bus6(busNumber=6)
    annotation (Placement(transformation(extent={{0,6},{16,36}})));
  Basic.Buses.Bus bus7(busNumber=16, Unom=10)
    annotation (Placement(transformation(extent={{132,60},{148,90}})));
  Basic.Buses.Bus bus8(busNumber=18, Unom=10)
    annotation (Placement(transformation(extent={{80,60},{96,90}})));
  Basic.Buses.Bus bus9(busNumber=1)
    annotation (Placement(transformation(extent={{38,60},{54,90}})));
  Basic.Buses.Bus bus10(busNumber=7)
    annotation (Placement(transformation(extent={{-8,62},{8,92}})));
  Basic.Buses.Bus bus11(busNumber=8, Unom=10)
    annotation (Placement(transformation(extent={{60,22},{76,52}})));
  Basic.Buses.Bus bus12(busNumber=9)
    annotation (Placement(transformation(extent={{-86,58},{-70,88}})));
  Basic.Buses.Bus bus13(busNumber=10)
    annotation (Placement(transformation(extent={{-52,24},{-36,54}})));
  Basic.Buses.Bus bus14(busNumber=11, Unom=10)
    annotation (Placement(transformation(extent={{-58,-46},{-42,-16}})));
  Basic.Buses.Bus bus15(busNumber=13, Unom=10)
                                      annotation (Placement(transformation(
        extent={{-8,-15},{8,15}},
        rotation=0,
        origin={-114,25})));
  Basic.Buses.Bus bus17(busNumber=14, Unom=750)
    annotation (Placement(transformation(extent={{-170,58},{-154,88}})));
  Basic.Branches.El_Braking_Series el_Braking_Series(Unom=10, Rline=0.25)
    annotation (Placement(transformation(extent={{98,64},{124,88}})));
  Basic.Transformers.Transformer TG1(
    Rtrans=0.35,
    Xtrans=13.25,
    Btrans=45.9) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={68,74})));
  Basic.Branches.HVline L1(
    Unom=330,
    Rline=9.12,
    Xline=62.32,
    Bline1=647.9/2,
    Bline2=647.9/2)
    annotation (Placement(transformation(extent={{18,64},{38,84}})));
  Basic.Branches.HVline L3(
    Unom=330,
    Rline=4.8,
    Xline=26.48,
    Bline1=270.4/2,
    Bline2=270.4/2)
    annotation (Placement(transformation(extent={{-52,64},{-32,84}})));
  Basic.Branches.HVline L4(
    Unom=330,
    Rline=6,
    Xline=33.1,
    Bline1=338/2,
    Bline2=338/2)
    annotation (Placement(transformation(extent={{-76,28},{-56,48}})));
  Basic.Branches.HVline L5(
    Unom=330,
    Rline=4.8,
    Xline=26.48,
    Bline1=270.4/2,
    Bline2=270.4/2)
    annotation (Placement(transformation(extent={{-36,28},{-16,48}})));
  Basic.Transformers.Autotransformer AT2(
    Unom_HV=750,
    Unom_MV=330,
    Unom_LV=110,
    Rtrans_HV=0.25,
    Xtrans_HV=29.55,
    Btrans=12.4,
    Rtrans_MV=0.25,
    Xtrans_MV=0,
    Rtrans_LV=0.68,
    Xtrans_LV=49.25)
    annotation (Placement(transformation(extent={{-134,58},{-108,84}})));
  Basic.Transformers.Transformer T1(
    Unom=330,
    Rtrans=1.04,
    Xtrans=27.14,
    Btrans=28.4) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-46,4})));
  Basic.Branches.HVline L6(
    Unom=330,
    Rline=2.4,
    Xline=16.4,
    Bline1=170.5/2,
    Bline2=170.5/2) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={8,54})));
  Basic.Transformers.Autotransformer AT1(
    Unom_HV=750,
    Unom_MV=330,
    Unom_LV=10,
    Rtrans_HV=0.25,
    Xtrans_HV=29.55,
    Btrans=12.4,
    Rtrans_MV=0.25,
    Xtrans_MV=0,
    Rtrans_LV=0.68,
    Xtrans_LV=49.25) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-14})));
  Basic.Buses.Bus bus4(busNumber=15, Unom=10)
    annotation (Placement(transformation(extent={{88,-24},{104,6}})));
  Basic.Transformers.Transformer transformer2(
    Unom=10,
    Rtrans=0,
    Xtrans=0.03,
    Btrans=99170)                             annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={78,-10})));
  Basic.Branches.HVline L2(
    Unom=750,
    Rline=6.24,
    Xline=80.08,
    Bline1=977.6/2,
    Bline2=977.6/2)
    annotation (Placement(transformation(extent={{24,-70},{44,-50}})));
  Basic.Transformers.Transformer TG2(
    Unom=750,
    Rtrans=0.48,
    Xtrans=34.65,
    Btrans=13.3) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={68,-60})));
  Basic.Branches.El_Braking_Series el_Braking_Series1(Unom=20, Rline=0.25)
    annotation (Placement(transformation(extent={{94,-68},{120,-44}})));
  Basic.Branches.El_Braking_Shunt el_Braking_Shunt(Unom=10)
    annotation (Placement(transformation(extent={{118,38},{138,58}})));
  Basic.Branches.El_Braking_Shunt el_Braking_Shunt1(Unom=20)
    annotation (Placement(transformation(extent={{108,-92},{128,-72}})));
  Basic.Shunts.Constant_Conductivity_Load Load_1(Pn=500, Qn=164.4)
    annotation (Placement(transformation(extent={{116,-30},{136,-10}})));
  Basic.Shunts.Constant_Conductivity_Load Load_2(Pn=280, Qn=92)
    annotation (Placement(transformation(extent={{-84,-52},{-64,-32}})));
  Basic.Shunts.Constant_Conductivity_Load Load_3(Pn=450, Qn=147.9)
    annotation (Placement(transformation(extent={{-150,4},{-130,24}})));
  Basic.Transformers.Transformer T2(
    Unom=330,
    Rtrans=0.66,
    Xtrans=17.27,
    Btrans=44.6)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=180,
        origin={38,40})));
  Basic.Shunts.Constant_Conductivity_Load Load_4(Pn=450, Qn=147.9)
    annotation (Placement(transformation(extent={{80,16},{100,36}})));
  Basic.Compensating_devices.Battery_of_static_capacitors
    battery_of_static_capacitors(Pc=0, Qc=120)
    annotation (Placement(transformation(extent={{144,-34},{164,-14}})));
  Basic.Compensating_devices.Battery_of_static_capacitors
    battery_of_static_capacitors1(Pc=0, Qc=86)
    annotation (Placement(transformation(extent={{106,12},{126,32}})));
  Basic.SysData sysData(
    Sbaz=1000,
    Ubaz=330,
    fbaz=50)
    annotation (Placement(transformation(extent={{-198,-94},{-166,-62}})));
  Basic.Shunts.ShortCircuitShunt shortCircuitShunt
    annotation (Placement(transformation(extent={{-20,28},{0,48}})));
equation
  // the formulas of the derivatives of the angles
  der(delta_G1_G2) = -G3.G.Wc*(G1.G.s - G2.G.s);
  der(delta_G1_G3) = -G3.G.Wc*(G1.G.s - G3.G.s);
  der(delta_G2_G3) = -G3.G.Wc*(G2.G.s - G3.G.s);

  // the equations of the relation of power and mutual angles
  G3.G.DeltaIJ = 0;
  G2.G.DeltaIJ = delta_G2_G3;
  G1.G.DeltaIJ = delta_G1_G3;

  // equating of basis slip to G1 generatot's slip
  G1.G.Ssys = G3.G.s;
  G2.G.Ssys = G3.G.s;
  G3.G.Ssys = G3.G.s;

protected
  model G_2
    Basic.Excitation_systems.Regulators.AVR_standart excitation_Regulator1(
      K0u=-20,
      K0w=0,
      K1w=0) annotation (Placement(transformation(
          extent={{-10,-10},{10,10}},
          rotation=0,
          origin={-64,20})));
    Interfaces.Pin_v2 Stator_pin annotation (Placement(transformation(
            rotation=0, extent={{-16,14},{-2,28}}), iconTransformation(
            extent={{2,9},{22,29}})));
  equation
    connect(G2.dUtr_pin,excitation_Regulator1. dV_pin) annotation (Line(
        points={{-47.6,29.6},{-47.6,36},{-78,36},{-78,27},{-73.25,27}},
        color={255,255,0},
        thickness=0.5));
    connect(excitation_Regulator1.dV_pin,excitation_Regulator1. dV1_pin)
      annotation (Line(
        points={{-73.25,27},{-73.25,24},{-73.25,24}},
        color={255,255,0},
        thickness=0.5));
    connect(G2.dWu_pin,excitation_Regulator1. dfsys_pin) annotation (Line(
        points={{-45.2,29.6},{-45.2,38},{-80,38},{-80,21},{-73.25,21}},
        color={255,255,0},
        thickness=0.5));
    connect(G2.dWf_pin,excitation_Regulator1. dfU_pin) annotation (Line(
        points={{-42.8,29.6},{-42.8,40},{-82,40},{-82,18},{-73.25,18}},
        color={255,255,0},
        thickness=0.5));
    connect(G2.dIf_pin,excitation_Regulator1. dif1_pin) annotation (Line(
        points={{-40.2,29.6},{-40.2,44},{-86,44},{-86,14},{-80,14},{-80,
            15.6},{-73.25,15.6}},
        color={255,255,0},
        thickness=0.5));
    connect(excitation_Regulator1.out_pin,G2. Ef_pin) annotation (Line(
        points={{-54.9167,21.2},{-50,21.2},{-50,22.2}},
        color={255,255,0},
        thickness=0.5));
    connect(G2.Ut_pin,excitation_Regulator1. Ut_pin) annotation (Line(
        points={{-37.8,29.6},{-37.8,46},{-88,46},{-88,12},{-73.1667,12},{
            -73.1667,13.6}},
        color={255,255,0},
        thickness=0.5));
    connect(Stator_pin, G2.Stator_pin) annotation (Line(points={{-9,21},{-8,
            22.2},{-34.2,22.2}},         color={28,108,200}));
    annotation (Diagram(coordinateSystem(extent={{-120,-40},{0,80}})), Icon(
          coordinateSystem(extent={{-120,-40},{0,80}}), graphics={
          Ellipse(
          extent={{-124,80},{4,-38}},
          lineColor={0,0,255}),
          Text(extent={{-102,58},{-18,32}},
                                          textString=
                                              "SM"),
          Text(extent={{-102,24},{-18,6}},textString=
                                              "with"),
          Text(extent={{-126,-40},{8,-58}}, textString=
                                                "%name"),
          Text(extent={{-114,-8},{-6,-24}}, textString=
                                               "ARV")}));
  end G_2;

protected
  model G_3
    Basic.Excitation_systems.Regulators.AVR_standart G3_Regulator(K0u=-50)
      annotation (Placement(transformation(
          extent={{-10,-10},{10,10}},
          rotation=0,
          origin={-8,-4})));
    Interfaces.Pin_v2 Stator_pin annotation (Placement(transformation(
            rotation=0, extent={{51,3},{57,9}}), iconTransformation(extent=
              {{47,-7},{58,4}})));
  equation
    connect(G3.dUtr_pin,G3_Regulator. dV_pin) annotation (Line(
        points={{6.6,6},{6.6,12},{-16,12},{-16,1},{-18.0833,1}},
        color={255,255,0},
        thickness=0.5));
    connect(G3_Regulator.dV_pin,G3_Regulator. dV1_pin) annotation (Line(
        points={{-18.0833,1},{-18.0833,1},{-18.0833,-2}},
        color={255,255,0},
        thickness=0.5));
    connect(G3.dWu_pin,G3_Regulator. dfsys_pin) annotation (Line(
        points={{9.4,6},{9.4,14},{-18,14},{-18,-5},{-18.0833,-5}},
        color={255,255,0},
        thickness=0.5));
    connect(G3.dWf_pin,G3_Regulator. dfU_pin) annotation (Line(
        points={{12,6},{12,16},{-20,16},{-20,-8},{-18.0833,-8}},
        color={255,255,0},
        thickness=0.5));
    connect(G3.dIf_pin,G3_Regulator. dif1_pin) annotation (Line(
        points={{14.8,6},{14.8,20},{-24,20},{-24,-10},{-18,-10},{-18,-10.4},{-18.0833,
            -10.4}},
        color={255,255,0},
        thickness=0.5));
    connect(G3_Regulator.out_pin,G3. Ef_pin) annotation (Line(
        points={{2.08333,-4.8},{2,-4.8},{2,-4}},
        color={255,255,0},
        thickness=0.5));
    connect(G3.Ut_pin,G3_Regulator. Ut_pin) annotation (Line(
        points={{17.6,6},{17.6,22},{-26,22},{-26,-20},{-18,-20},{-18,-12.4}},
        color={255,255,0},
        thickness=0.5));
    connect(Stator_pin, G3.Stator_pin) annotation (Line(points={{54,6},{54,-4},{
            22,-4}},      color={28,108,200}));
    annotation (Diagram(coordinateSystem(extent={{-30,-30},{30,30}})), Icon(
          coordinateSystem(extent={{-30,-30},{30,30}}), graphics={
          Ellipse(
          extent={{-42,38},{48,-42}},
          lineColor={0,0,255}),
          Text(extent={{-34,28},{36,10}}, textString=
                                              "SM"),
          Text(extent={{-36,8},{40,-8}},  textString=
                                              "with"),
          Text(extent={{-58,-42},{64,-54}}, textString=
                                                "%name"),
          Text(extent={{-48,-12},{52,-24}}, textString=
                                               "ARV")}));
  end G_3;

  model G_1
    Basic.Excitation_systems.Regulators.AVR_standart excitation_Regulator(
        K0u=-20) annotation (Placement(transformation(
          extent={{-10,-10},{10,10}},
          rotation=0,
          origin={38,36})));
    Interfaces.Pin_v2 pin_v2_2 annotation (Placement(transformation(extent=
              {{80,36},{84,40}}), iconTransformation(extent={{100,44},{114,
              58}})));
  equation
    connect(G1.dUtr_pin,excitation_Regulator. dV_pin) annotation (Line(
        points={{54.4,45.6},{54.4,52},{24,52},{24,43},{28.75,43}},
        color={255,255,0},
        thickness=0.5));
    connect(excitation_Regulator.dV_pin,excitation_Regulator. dV1_pin)
      annotation (Line(
        points={{28.75,43},{28.75,43},{28.75,40}},
        color={255,255,0},
        thickness=0.5));
    connect(G1.dWu_pin,excitation_Regulator. dfsys_pin) annotation (Line(
        points={{56.8,45.6},{56.8,54},{22,54},{22,37},{28.75,37}},
        color={255,255,0},
        thickness=0.5));
    connect(G1.dWf_pin,excitation_Regulator. dfU_pin) annotation (Line(
        points={{59.2,45.6},{59.2,56},{20,56},{20,34},{28.75,34}},
        color={255,255,0},
        thickness=0.5));
    connect(G1.dIf_pin,excitation_Regulator. dif1_pin) annotation (Line(
        points={{61.8,45.6},{61.8,60},{16,60},{16,30},{22,30},{22,31.6},{
            28.75,31.6}},
        color={255,255,0},
        thickness=0.5));
    connect(excitation_Regulator.out_pin,G1. Ef_pin) annotation (Line(
        points={{47.0833,37.2},{52,37.2},{52,38.2}},
        color={255,255,0},
        thickness=0.5));
    connect(G1.Stator_pin,pin_v2_2)  annotation (Line(points={{67.8,38.2},{
            68,38},{82,38}},
                       color={28,108,200}));
    connect(G1.Ut_pin,excitation_Regulator. Ut_pin) annotation (Line(
        points={{64.2,45.6},{64.2,48},{66,48},{66,64},{14,64},{14,29.6},{
            28.8333,29.6}},
        color={255,255,0},
        thickness=0.5));
    annotation (Diagram(coordinateSystem(extent={{-40,-40},{120,120}})), Icon(
          coordinateSystem(extent={{-40,-40},{120,120}}), graphics={
          Ellipse(
          extent={{-26,110},{102,-8}},
          lineColor={0,0,255}),
          Text(extent={{-4,88},{80,62}},  textString=
                                              "SM"),
          Text(extent={{-4,54},{80,36}},  textString=
                                              "with"),
          Text(extent={{-28,-10},{106,-28}},textString=
                                                "%name"),
          Text(extent={{-16,22},{92,6}},    textString=
                                               "ARV")}));
  end G_1;
equation
  connect(G3.inp, bus17.bus_pin) annotation (Line(points={{-172,71},{-172,71.9},
          {-162.1,71.9}},       color={28,108,200}));
  connect(G1.inp, bus7.bus_pin) annotation (Line(points={{150,74.7273},{150,
          73.9},{139.9,73.9}},
                         color={28,108,200}));
  connect(G2.inp, bus1.bus_pin) annotation (Line(points={{152,-58.5455},{152,
          -58.1},{133.9,-58.1}},
                          color={28,108,200}));
  connect(el_Braking_Series.out, bus7.bus_pin) annotation (Line(points={{124,74.08},
          {124,73.9},{139.9,73.9}}, color={28,108,200}));
  connect(bus8.bus_pin, el_Braking_Series.inp) annotation (Line(points={{87.9,73.9},
          {90,73.9},{90,74},{98,74},{98,74.08}},   color={28,108,200}));
  connect(TG1.inp, bus8.bus_pin) annotation (Line(points={{78,73.5},{78,73.9},{
          87.9,73.9}}, color={28,108,200}));
  connect(TG1.out, bus9.bus_pin) annotation (Line(points={{58,73.5},{58,73.9},{
          45.9,73.9}}, color={28,108,200}));
  connect(L1.out, bus9.bus_pin) annotation (Line(points={{38,75.5},{38,73.9},{45.9,
          73.9}},      color={28,108,200}));
  connect(L1.inp, bus10.bus_pin) annotation (Line(points={{18.2,75.5},{18.2,76},
          {10,76},{10,75.9},{-0.1,75.9}}, color={28,108,200}));
  connect(L3.out, bus10.bus_pin) annotation (Line(points={{-32,75.5},{-16,75.5},
          {-16,75.9},{-0.1,75.9}}, color={28,108,200}));
  connect(L3.inp, bus12.bus_pin) annotation (Line(points={{-51.8,75.5},{-62,75.5},
          {-62,71.9},{-78.1,71.9}},       color={28,108,200}));
  connect(L4.inp, bus12.bus_pin) annotation (Line(points={{-75.8,39.5},{-75.8,58.75},
          {-78.1,58.75},{-78.1,71.9}},        color={28,108,200}));
  connect(L4.out, bus13.bus_pin) annotation (Line(points={{-56,39.5},{-48,39.5},
          {-48,37.9},{-44.1,37.9}}, color={28,108,200}));
  connect(L5.inp, bus13.bus_pin) annotation (Line(points={{-35.8,39.5},{-35.8,38.75},
          {-44.1,38.75},{-44.1,37.9}},        color={28,108,200}));
  connect(AT2.MV_pin, bus12.bus_pin) annotation (Line(points={{-108,74.9},{-90,74.9},
          {-90,74},{-82,74},{-82,71.9},{-78.1,71.9}},       color={28,108,200}));
  connect(AT2.LV_pin, bus15.bus_pin) annotation (Line(points={{-108.26,60.6},{-98,
          60.6},{-98,23.9},{-114.1,23.9}}, color={28,108,200}));
  connect(bus13.bus_pin, T1.out) annotation (Line(points={{-44.1,37.9},{-44.1,
          25.95},{-46.5,25.95},{-46.5,14}}, color={28,108,200}));
  connect(T1.inp, bus14.bus_pin) annotation (Line(points={{-46.5,-6},{-38,-6},{
          -38,-32},{-44,-32},{-44,-32.1},{-50.1,-32.1}}, color={28,108,200}));
  connect(L6.inp, L1.inp) annotation (Line(points={{9.5,63.8},{10,63.8},{10,75.5},
          {18.2,75.5}},       color={28,108,200}));
  connect(L5.out, L3.out) annotation (Line(points={{-16,39.5},{-16,75.5},{-32,75.5}},
                  color={28,108,200}));
  connect(L6.out, bus6.bus_pin) annotation (Line(points={{9.5,44},{12,44},{12,19.9},
          {7.9,19.9}},       color={28,108,200}));
  connect(AT1.MV_pin, bus6.bus_pin) annotation (Line(points={{-3,-4},{0,-4},{0,8},
          {-4,8},{-4,19.9},{7.9,19.9}},    color={28,108,200}));
  connect(AT1.LV_pin, bus5.bus_pin) annotation (Line(points={{8,-4.2},{46,-4.2},
          {46,-10.1},{57.9,-10.1}}, color={28,108,200}));
  connect(bus5.bus_pin, transformer2.out) annotation (Line(points={{57.9,-10.1},
          {62,-10.1},{62,-10.5},{68,-10.5}},
                                  color={28,108,200}));
  connect(transformer2.inp, bus4.bus_pin) annotation (Line(points={{88,-10.5},{88,
          -10.1},{95.9,-10.1}},                   color={28,108,200}));
  connect(AT1.HV_pin, bus3.bus_pin) annotation (Line(points={{-0.6,-24},{-0.6,-60.1},
          {17.9,-60.1}},        color={28,108,200}));
  connect(L2.inp, bus3.bus_pin) annotation (Line(points={{24.2,-58.5},{24.2,-60.1},
          {17.9,-60.1}}, color={28,108,200}));
  connect(L2.out, bus2.bus_pin) annotation (Line(points={{44,-58.5},{44,-58},{48,
          -58},{48,-60.1},{51.9,-60.1}},    color={28,108,200}));
  connect(bus2.bus_pin, TG2.out) annotation (Line(points={{51.9,-60.1},{51.9,-60.5},
          {58,-60.5}}, color={28,108,200}));
  connect(TG2.inp, bus.bus_pin) annotation (Line(points={{78,-60.5},{78,-58.1},{
          83.9,-58.1}},  color={28,108,200}));
  connect(el_Braking_Series1.out, bus1.bus_pin) annotation (Line(points={{120,-57.92},
          {124,-57.92},{124,-58.1},{133.9,-58.1}}, color={28,108,200}));
  connect(el_Braking_Shunt.inp, bus7.bus_pin) annotation (Line(points={{128,57.8},
          {128,73.9},{139.9,73.9}},                                     color={28,
          108,200}));
  connect(el_Braking_Shunt1.inp, el_Braking_Series1.out)
    annotation (Line(points={{118,-72.2},{118,-66},{120,-66},{120,-57.92}},
                                                        color={28,108,200}));
  connect(Load_1.inp, bus4.bus_pin) annotation (Line(points={{126,-10.2},{126,-4},
          {110,-4},{110,-10.1},{95.9,-10.1}},
                                     color={28,108,200}));
  connect(Load_3.inp, bus15.bus_pin) annotation (Line(points={{-140,23.8},{-140,
          24},{-114.1,24},{-114.1,23.9}},   color={28,108,200}));
  connect(Load_2.inp, bus14.bus_pin) annotation (Line(points={{-74,-32.2},{-74,-32},
          {-54,-32},{-54,-32.1},{-50.1,-32.1}},
                                             color={28,108,200}));
  connect(Load_4.inp, bus11.bus_pin) annotation (Line(points={{90,35.8},{82,35.8},
          {82,35.9},{67.9,35.9}},       color={28,108,200}));
  connect(battery_of_static_capacitors.inp, Load_1.inp) annotation (Line(points={{154,
          -14.2},{154,-2},{126,-2},{126,-10.2}},  color={28,108,200}));
  connect(battery_of_static_capacitors1.inp, Load_4.inp) annotation (Line(
        points={{116,31.8},{116,36},{90,36},{90,35.8}}, color={28,108,200}));
  connect(bus17.bus_pin, AT2.HV_pin) annotation (Line(points={{-162.1,71.9},{-148.05,
          71.9},{-148.05,71.78},{-134,71.78}},         color={28,108,200}));
  connect(shortCircuitShunt.inp, bus10.bus_pin) annotation (Line(points={{-10,
          47.75},{-6,47.75},{-6,75.9},{-0.1,75.9}}, color={28,108,200}));
  connect(el_Braking_Series1.inp, bus.bus_pin) annotation (Line(points={{94,-57.92},
          {94,-58},{83.9,-58},{83.9,-58.1}}, color={28,108,200}));
  connect(T2.out, L6.out) annotation (Line(points={{28,39.5},{12,39.5},{12,44},
          {9.5,44}}, color={28,108,200}));
  connect(T2.inp, bus11.bus_pin) annotation (Line(points={{48,39.5},{58,39.5},{
          58,35.9},{67.9,35.9}}, color={28,108,200}));
  annotation (experiment(
      StopTime=80,
      __Dymola_NumberOfIntervals=5000,
      Tolerance=1e-06,
      __Dymola_Algorithm="Dassl"),
    Diagram(coordinateSystem(extent={{-200,-100},{180,140}}), graphics={Text(
          extent={{-128,98},{-112,88}},
          textColor={28,108,200},
          textString="12"), Text(
          extent={{16,-8},{20,-18}},
          textColor={28,108,200},
          textString="4")}),
    Icon(coordinateSystem(extent={{-200,-100},{180,140}}), graphics={
        Ellipse(lineColor = {75,138,73},
                fillColor={255,255,255},
                fillPattern = FillPattern.Solid,
                extent={{-138,-102},{106,140}}),
        Polygon(lineColor = {0,0,255},
                fillColor = {75,138,73},
                pattern = LinePattern.None,
                fillPattern = FillPattern.Solid,
                points={{-70,110},{96,20},{-70,-70},{-70,110}})}),
    Documentation(info="<html>
<p>This scheme is widely used in Peter the Great St. Petersburg Polytechnic university as a part for bachelor&apos;s degree thesis last chapter, which is dedicated to dynamic stability investigarion. </p>
<p>Each node of this scheme has a short circuit shunt, which allows to simulate different types of short circuit. </p>
<p>The main purpose of this scheme is to show and teach the students the main ways to increase the degree of dynamic stability, which can be expressed in limit short circuit time. </p>
<p>Specifically in this scheme the scenario is as follows:</p>
<p><b>0 s</b>: start;</p>
<p><b>50 s</b>: three-phase short-circuit in node_7;</p>
<p><b>50.2 s</b>: end of short-circuit, disconnection of L1;</p>
<p><b>50.4 s</b>: reduction of the G1 power plant active power generation;</p>
<p><b>50.5 s</b>: automatic reclosing of L1;</p>
<p><b>65 s</b>: three-phase short-circuit in node_2;</p>
<p><b>65.1 s: </b>start of fast G2&nbsp;turbine&nbsp;valving&nbsp;control;</p>
<p><b>65.15 s: </b>end of short circuit;</p>
<p><b>65.3 s</b>: end of G2 fast turbine valving control</p>
<p><b>80 s</b>: end. </p>
<table cellspacing=\"0\" cellpadding=\"0\" border=\"1\"><tr>
<td valign=\"top\"><p align=\"center\"><span style=\"font-family: Times New Roman; font-size: 14pt;\">U2/U1</span></p><p align=\"center\">kV </p></td>
<td valign=\"top\"><p align=\"center\"><span style=\"font-family: Times New Roman; font-size: 14pt;\">P2/P1</span></p><p align=\"center\">MW </p></td>
<td valign=\"top\"><p align=\"center\">L1</p><p align=\"center\">km </p></td>
<td valign=\"top\"><p align=\"center\">L2</p><p align=\"center\">km </p></td>
<td valign=\"top\"><p align=\"center\">L3 </p><p align=\"center\">km </p><p align=\"center\"><span style=\"font-size: 12pt;\">&nbsp;</span> </p></td>
<td valign=\"top\"><p align=\"center\">L4 </p><p align=\"center\">km </p></td>
<td valign=\"top\"><p align=\"center\">L5 </p><p align=\"center\">km </p></td>
<td valign=\"top\"><p align=\"center\">L6 </p><p align=\"center\">km </p></td>
<td valign=\"top\"><p align=\"center\">Pl1 </p><p align=\"center\">MW </p></td>
<td valign=\"top\"><p align=\"center\">Pl2 </p><p align=\"center\">MW </p></td>
<td valign=\"top\"><p align=\"center\">Pl3 </p><p align=\"center\">MW </p></td>
<td valign=\"top\"><p align=\"center\">Pl4 </p><p align=\"center\">MW </p></td>
<td valign=\"top\"><p align=\"center\"><span style=\"font-family: Times New Roman; font-size: 14pt;\"><img src=\"file:///C:/Users/A4F7~1/AppData/Local/Temp/msohtmlclip1/01/clip_image030.png\"/></span> </p></td>
</tr>
<tr>
<td valign=\"top\"><p align=\"center\"><br><span style=\"font-size: 12pt;\">750/330</span> </p></td>
<td valign=\"top\"><p align=\"center\"><span style=\"font-size: 12pt;\">880/360</span> </p></td>
<td valign=\"top\"><p align=\"center\"><span style=\"font-size: 12pt;\">190</span> </p></td>
<td valign=\"top\"><p align=\"center\"><span style=\"font-size: 12pt;\">260</span> </p></td>
<td valign=\"top\"><p align=\"center\"><span style=\"font-size: 12pt;\">80</span> </p></td>
<td valign=\"top\"><p align=\"center\"><span style=\"font-size: 12pt;\">100</span> </p></td>
<td valign=\"top\"><p align=\"center\"><span style=\"font-size: 12pt;\">80</span> </p></td>
<td valign=\"top\"><p align=\"center\"><span style=\"font-size: 12pt;\">50</span> </p></td>
<td valign=\"top\"><p align=\"center\"><span style=\"font-size: 12pt;\">500</span> </p></td>
<td valign=\"top\"><p align=\"center\"><span style=\"font-size: 12pt;\">280</span> </p></td>
<td valign=\"top\"><p align=\"center\"><span style=\"font-size: 12pt;\">450</span> </p></td>
<td valign=\"top\"><p align=\"center\"><span style=\"font-size: 12pt;\">450</span> </p></td>
<td valign=\"top\"><p align=\"center\"><span style=\"font-size: 12pt;\">0.95</span> </p></td>
</tr>
</table>
</html>"));
end Three_maschine_scheme;
