within OMLET.Examples;
model Simple_model_with_AT_1
  Real delta_G1_G2(start=-7.297346115112305)
                   "Mutual angle";
  parameter Boolean globalDisplay_U = true;
  parameter Boolean globalDisplay_S = true;

  OMLET.Basic.Generators.Infinite_bus_simple IB(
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
    TregOff=9) annotation (Placement(transformation(extent={{106,-6},{76,26}})));
  OMLET.Basic.Transformers.Transformer Transformer(
    Sbaz=Transformer.sysData.Sbaz,
    n_step=0,
    Unom=110,
    Rtrans=0.2,
    Xtrans=10,
    Btrans=3,
    displayPowerFlow=globalDisplay_S)
    annotation (Placement(transformation(extent={{-36,-6},{-10,24}})));
  OMLET.Basic.Branches.HVline Line_1(
    Rline=2.5,
    Xline=29,
    Bline1=170,
    Bline2=170,
    TLineOff=1000.2,
    dTLineOff=10000,
    Koff=1000,
    displayPowerFlow=globalDisplay_S,
    inService=true)
    annotation (Placement(transformation(extent={{36,-10},{62,26}})));
  OMLET.Basic.Buses.Bus node_1(Unom=20, displayVoltage=globalDisplay_U)
    annotation (Placement(transformation(extent={{-54,-2},{-34,22}})));
  OMLET.Basic.Buses.Bus node_3(busNumber=3, displayVoltage=globalDisplay_U)
    annotation (Placement(transformation(extent={{60,-2},{80,22}})));
  OMLET.Basic.Buses.Bus node_2(busNumber=2, displayVoltage=globalDisplay_U)
    annotation (Placement(transformation(extent={{18,-2},{38,22}})));

  inner OMLET.Basic.SysData sysData(
    Sbaz=1000,
    Ubaz=330,
    fbaz=50)
    annotation (Placement(transformation(extent={{-78,-44},{-58,-24}})));
  OMLET.Basic.Shunts.ShortCircuitShunt SCS(
    Bn=100000,
    Gn=100000,
    TkzOn=1000,
    dTkzOn=0.2)
    annotation (Placement(transformation(extent={{-18,-42},{0,-18}})));

  OMLET.Basic.Generators.SM_with_exciter_and_AVR_SD G(
    TregOff=9,
    Kemax=2.5,
    Kemin=-2,
    Pg=500,
    Ut=20.5,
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
    annotation (Placement(transformation(extent={{-98,-6},{-52,26}})));
  OMLET.Basic.Branches.HVline Line_2(
    Rline=2.5,
    Xline=29,
    Bline1=170,
    Bline2=170,
    displayPowerFlow=globalDisplay_S)
    annotation (Placement(transformation(extent={{36,-48},{62,-12}})));
  Basic.Transformers.Autotransformer AT(Xtrans_MV=-5)
    annotation (Placement(transformation(extent={{-4,16},{20,38}})));
  Basic.Shunts.Constant_Conductivity_Load constant_Conductivity_Load(
    Unom=10,
    Pn=10,
    Qn=1) annotation (Placement(transformation(extent={{4,-34},{24,-14}})));
equation
  // the formula of the derivative of the angle
  der(delta_G1_G2) =IB.G.Wc*(IB.G.s - G.G.s);

  // the equations of the relation of power and mutual angles
  IB.G.DeltaIJ = 0;
  G.G.DeltaIJ = delta_G1_G2;

  // equating of basis slip to G2 generator's slip
  G.G.Ssys = IB.G.s;
  IB.G.Ssys =IB.G.s;

  connect(node_1.bus_pin, Transformer.inp) annotation (Line(points={{-44.125,
          9.12},{-44.125,9.75},{-36,9.75}}, color={28,108,200}));
  connect(Line_1.out, node_3.bus_pin) annotation (Line(points={{62,10.7},{62,
          9.12},{69.875,9.12}},                 color={28,108,200}));
  connect(node_3.bus_pin,IB. inp) annotation (Line(points={{69.875,9.12},{
          69.875,10},{76,10}},
                        color={28,108,200}));
  connect(node_2.bus_pin, Line_1.inp) annotation (Line(points={{27.875,9.12},{
          27.875,10.7},{36.26,10.7}},         color={28,108,200}));
  connect(Line_2.inp, Line_1.inp) annotation (Line(points={{36.26,-27.3},{36.26,
          -27.3},{36.26,10.7},{36.26,10.7}},
                        color={28,108,200}));
  connect(Line_2.out, Line_1.out)
    annotation (Line(points={{62,-27.3},{62,-27.3},{62,10.7},{62,10.7}},
                                                    color={28,108,200}));
  connect(SCS.inp, Transformer.out) annotation (Line(points={{-9,-18.3},{-10,-18.3},
          {-10,9.75}}, color={28,108,200}));
  connect(G.inp, node_1.bus_pin) annotation (Line(points={{-52,8.54545},{-52,
          9.12},{-44.125,9.12}}, color={28,108,200}));
  connect(AT.MV_pin, Transformer.out) annotation (Line(points={{20,30.3},{22,
          30.3},{22,24},{14,24},{14,9.75},{-10,9.75}}, color={28,108,200}));
  connect(AT.HV_pin, node_2.bus_pin) annotation (Line(points={{-4,27.66},{12,
          27.66},{12,9.12},{27.875,9.12}}, color={28,108,200}));
  connect(AT.LV_pin, constant_Conductivity_Load.inp) annotation (Line(points={{
          19.76,18.2},{19.76,2.1},{14,2.1},{14,-14.2}}, color={28,108,200}));
  annotation (Documentation(info="<html>
<p>Calssical model of the simpliest power energy system, which is used to study the basics of transient processes. </p>
<p><b>0 s</b>: start;</p>
<p><b>10 s</b>: three-phase short-circuit in node_2;</p>
<p><b>10.2 s</b>: end of short-circuit, disconnection of the Line_2;</p>
<p><b>30 s</b>: end. </p>
<p>Модель типа &quot;генератор - трансформатор - линия - шины бесконечной мощности&quot;. </p>
<p><b>0 с: </b>старт;</p>
<p><b>10 с:</b> начало 3-фазного КЗ в узле 2;</p>
<p><b>10.2 с: </b>окончание КЗ, отключение линии №1;</p>
<p><b>30 с: </b>финиш расчета;</p>
</html>"),
       experiment(
      StopTime=30,
      __Dymola_NumberOfIntervals=1000,
      Tolerance=1e-05,
      __Dymola_Algorithm="Lsodar"),
    Icon(coordinateSystem(extent={{-80,-60},{100,40}}),
         graphics={
        Ellipse(lineColor = {75,138,73},
                fillColor={255,255,255},
                fillPattern = FillPattern.Solid,
                extent={{-74,-72},{78,74}}),
        Polygon(lineColor = {0,0,255},
                fillColor = {75,138,73},
                pattern = LinePattern.None,
                fillPattern = FillPattern.Solid,
                points={{-22,56},{60,0},{-22,-52},{-22,56}})}),
    Diagram(coordinateSystem(extent={{-80,-60},{100,40}})),
    __Dymola_selections={Selection(name="EMT analysis", override=true)});
end Simple_model_with_AT_1;
