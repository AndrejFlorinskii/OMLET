within OMLET.Examples;
model Simple_model_with_AT
  Real delta_G1_G2 "Mutual angle";
  parameter Boolean globalDisplay_U = true;
  parameter Boolean globalDisplay_S = true;

  Basic.Branches.HVline HVline_1(
    Rline=2.5,
    Xline=29,
    Bline1=170,
    Bline2=170,
    displayPowerFlow=globalDisplay_S)
    annotation (Placement(transformation(extent={{14,-10},{40,26}})));
  Basic.Buses.Bus node_1(Unom=20, displayVoltage=globalDisplay_U)
    annotation (Placement(transformation(extent={{-106,-2},{-86,22}})));
  Basic.Buses.Bus node_3(busNumber=3, displayVoltage=globalDisplay_U)
    annotation (Placement(transformation(extent={{38,-2},{58,22}})));
  Basic.Buses.Bus node_2(busNumber=2, displayVoltage=globalDisplay_U)
    annotation (Placement(transformation(extent={{-66,-2},{-46,22}})));

  inner Basic.SysData sysData(
    Sbaz=1000,
    Ubaz=330,
    fbaz=50)
    annotation (Placement(transformation(extent={{-140,-64},{-120,-44}})));

  Basic.Transformers.Transformer transformer(
    Sbaz=sysData.Sbaz,
    n_step=2,
    Unom=115,
    Rtrans=0.4,
    Xtrans=10,
    Btrans=10) annotation (Placement(transformation(
        extent={{-12,-13},{12,13}},
        rotation=0,
        origin={-76,9})));
  Basic.Transformers.Autotransformer autotransformer(
    n_step=0,
    Unom_HV=340,
    Unom_MV=115,
    Rtrans_HV=1,
    Xtrans_HV=58,
    Rtrans_MV=0.32,
    Xtrans_MV=-2.5,
    Rtrans_LV=2.8,
    Xtrans_LV=130,
    Btrans=0)     annotation (Placement(transformation(
        extent={{-12,-12},{12,12}},
        rotation=180,
        origin={-28,12})));
  Basic.Shunts.Constant_Conductivity_Load Constant_Conductivity_Load_1(
    Pn=10,
    Qn=1,
    displayPowerFlow=globalDisplay_S)
    annotation (Placement(transformation(extent={{-28,-40},{-4,-16}})));
  Basic.Generators.SM_with_exciter_and_AVR_SD G1(
    TregOff=9,
    Kemax=2.5,
    Kemin=-2,
    Pg=500,
    Ut=21,
    Pnom=500,
    Ugnom=20,
    Sbaz=sysData.Sbaz,
    Xd_p=1.741,
    Xq_p=1.74,
    Xs_p=0.126,
    Tj_p=12.122,
    X2q_p=0.16,
    X2d_p=0.165,
    X1d_p=0.241,
    Td0=9.2,
    T2d0_p=0.04,
    T2q0_p=0.05,
    Sigma=0.0475,
    K0u=20,
    Uforc=0,
    Udeforc=0,
    Tforcedelay=0,
    cosfi_nom=0.8,
    displayPowerFlow=globalDisplay_S,
    fbaz=sysData.fbaz,
    pq_table=OMLET.Data.TVV_500_2,
    Te=0.12,
    selfExcitation=true,
    AVR(
      ExcitationCurrent(x(start={0.0})),
      FrequencyBlockD(x(start={9.508497811339112E-08})),
      FrequencyBlockU(x(start={0.17528675496578217})),
      SimpleExciter(x(start={9.593826689524576E-05})),
      VoltageDerivative(x(start={-4.756775069836294E-06}))),
    exciter(Excitation_delay(x(start={1.8263931274414062}))),
    Umax=6,
    Umin=-6,
    inService_1=true,
    Kd=0,
    Kig_exc=1,
    Kif_exc=1,
    Ku_exc=1,
    ASR(Time_constant(x(start={0.5}))),
    Tauc=0.08,
    G(T2d0_p=0.04,
      T2q0_p=0.05,
      id(start=-0.40969958901405334),
      iq(start=0.2738809287548065)),
    Q_limit_cond=true)
    annotation (Placement(transformation(extent={{-156,-4},{-110,28}})));
  Basic.Generators.Infinite_bus_simple       G2(
    Mtmax=1.1,
    Mtmin=-1.1,
    Ut=330,
    X1d_p=0.05,
    Sigma=0.0001,
    Tauc=0.0001,
    Pnom=1000,
    displayPowerFlow=globalDisplay_S,
    Sbaz=sysData.Sbaz,
    fbaz=sysData.fbaz,
    Qmax=9999,
    Qmin=-9999,
    cosfi_nom=0.9,
    Ugnom=330,
    Tj_p=500,
    G(Pg(start=-495.3849792480469), Qgen(start=-70.46939086914062)),
    TregOff=9) annotation (Placement(transformation(extent={{96,-4},{66,28}})));
  Basic.Branches.HVline HVline_2(
    Rline=2.5,
    Xline=29,
    Bline1=170,
    Bline2=170,
    displayPowerFlow=globalDisplay_S)
    annotation (Placement(transformation(extent={{16,-46},{42,-10}})));
equation
  // the formula of the derivative of the angle
  der(delta_G1_G2) = G2.G.Wc*(G2.G.s - G1.G.s);

  // the equations of the relation of power and mutual angles
  G2.G.DeltaIJ = 0;
  G1.G.DeltaIJ = delta_G1_G2;

  // equating of basis slip to G2 generator's slip
  G1.G.Ssys = G2.G.s;
  G2.G.Ssys = G2.G.s;

  connect(HVline_1.out, node_3.bus_pin) annotation (Line(points={{40,10.7},{40,
          10},{48,10},{48,9.12},{47.875,9.12}}, color={28,108,200}));
  connect(node_1.bus_pin, transformer.inp) annotation (Line(points={{-96.125,
          9.12},{-96.125,9.65},{-88,9.65}}, color={28,108,200}));
  connect(transformer.out, node_2.bus_pin) annotation (Line(points={{-64,9.65},
          {-64,9.12},{-56.125,9.12}}, color={28,108,200}));
  connect(node_2.bus_pin, autotransformer.MV_pin) annotation (Line(points={{-56.125,
          9.12},{-48.0625,9.12},{-48.0625,8.4},{-40,8.4}},          color={
          28,108,200}));
  connect(autotransformer.HV_pin, HVline_1.inp) annotation (Line(points={{-16,
          11.28},{-16,-12},{8,-12},{8,10.7},{14.26,10.7}}, color={28,108,200}));
  connect(autotransformer.LV_pin, Constant_Conductivity_Load_1.inp) annotation (
     Line(points={{-39.76,21.6},{-39.76,26},{-10,26},{-10,-12},{-16,-12},{-16,
          -16.24}}, color={28,108,200}));
  connect(G1.inp, node_1.bus_pin) annotation (Line(points={{-110,10.5455},{-110,
          9.12},{-96.125,9.12}}, color={28,108,200}));
  connect(G2.inp, node_3.bus_pin) annotation (Line(points={{66,12},{58,12},{58,
          9.12},{47.875,9.12}}, color={28,108,200}));
  connect(HVline_2.inp, HVline_1.inp) annotation (Line(points={{16.26,-25.3},{8,
          -25.3},{8,10.7},{14.26,10.7}}, color={28,108,200}));
  connect(HVline_2.out, HVline_1.out) annotation (Line(points={{42,-25.3},{42,
          10.7},{40,10.7}}, color={28,108,200}));
  annotation (Documentation(info="<html>
<p>Calssical model of the simpliest power energy system, which is used to study the basics of transient processes. </p>
<p><b>0 s</b>: start;</p>
<p><b>30 s</b>: three-phase short-circuit in node_1;</p>
<p><b>30.1 s</b>: end of short-circuit, disconnection one of the two circuits of the Line_1;</p>
<p><b>35.1 s</b>: automatic reclosing of the Line_1 circuit ;</p>
<p><b>50 s</b>: end. </p>
</html>"),
       experiment(
      StopTime=50,
      __Dymola_NumberOfIntervals=1000,
      Tolerance=1e-05,
      __Dymola_Algorithm="Lsodar"),
    Icon(coordinateSystem(extent={{-140,-60},{100,40}}),
         graphics={
        Ellipse(lineColor = {75,138,73},
                fillColor={255,255,255},
                fillPattern = FillPattern.Solid,
                extent={{-94,-72},{58,74}}),
        Polygon(lineColor = {0,0,255},
                fillColor = {75,138,73},
                pattern = LinePattern.None,
                fillPattern = FillPattern.Solid,
                points={{-40,56},{42,0},{-40,-52},{-40,56}})}),
    Diagram(coordinateSystem(extent={{-140,-60},{100,40}})));
end Simple_model_with_AT;
