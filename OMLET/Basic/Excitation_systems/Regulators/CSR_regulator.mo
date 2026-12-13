within OMLET.Basic.Excitation_systems.Regulators;
model CSR_regulator
  parameter Real K0u=10 "Voltage deviation control coefficient";
  parameter Real K1u=0 "Voltage derivative control coefficient";
  parameter Real K0w=0 "Frequency deviation control coefficient";
  parameter Real K1w=0 "Frequency derivative control coefficient";
  parameter Real K0IL=0 "Line current deviation control coefficient";
  parameter Real K0delta=0 "Angle deviation control coefficient";
  parameter Real DL0=0;

  parameter Real Tokp=0.05 "The main channel of regulation time constant";
  constant Real T0u=0.09 "Voltage deviation time constant";
  constant Real T1u=0.039 "Voltage derivative time constant";
  constant Real Tfb=0.07 "Frequency block time constant";
  constant Real T0w=1.0 "Frequency deviation time constant";
  constant Real T1w=0.026 "Frequency derivative time constant";
  constant Real T0IL=0.02 "Field current derivative time constant";
  constant Real T0delta=0.3 "Angle deviation time constant";

  OMLET.Basic.Logic.Transfer_Function VoltageDeviation(b={-K0u}, a={T0u,1})
    annotation (extent=[-74,57.3333; -27.3333,104], Placement(transformation(
          extent={{-86,29.3333},{-39.3333,76}}, rotation=0)));
  OMLET.Basic.Logic.Transfer_Function VoltageDerivative(b={K1u,0}, a={T1u,1})
    annotation (extent=[-73.3333,17.3333; -26.6667,64], Placement(
        transformation(extent={{-85.3333,-2.6667},{-38.6667,44}}, rotation=0)));
  OMLET.Basic.Logic.Transfer_Function FrequencyBlockD(b={1}, a={Tfb,1})
    annotation (extent=[-82.6667,-22.6667; -48,24], Placement(transformation(
          extent={{-90.6667,-32.6667},{-56,14}}, rotation=0)));
  OMLET.Basic.Logic.Transfer_Function FrequencyBlockU(b={1,0}, a={Tfb,1})
    annotation (extent=[-82,-63.3333; -48,-16], Placement(transformation(extent
          ={{-90,-63.3333},{-56,-16}}, rotation=0)));
  OMLET.Basic.Logic.Transfer_Function FrequencyDeviation(b={K0w,0}, a={T0w,1})
    annotation (extent=[-28,-46; 10,2], Placement(transformation(extent={{-18,-40},
            {20,8}}, rotation=0)));
  OMLET.Basic.Logic.Transfer_Function FrequencyDerivative(b={K1w,0}, a={T1w,1})
    annotation (extent=[-24.6667,-19.3333; 10,28], Placement(transformation(
          extent={{-18.6667,-15.3333},{16,32}}, rotation=0)));
  OMLET.Basic.Logic.Transfer_Function CurrentDeviation(b={K0IL,0}, a={T0IL,1})
    annotation (extent=[-74,-102; -27.3333,-55.3333], Placement(transformation(
          extent={{-84,-88},{-37.3333,-41.3333}}, rotation=0)));
  OMLET.Basic.Logic.Transfer_Function SimpleExciter(b={1}, a={Tokp,1})
    annotation (extent=[56,-24; 83.3333,22.6667], Placement(transformation(
          extent={{72,-22},{121.333,22.6667}}, rotation=0)));
  OMLET.Interfaces.Signal_pin dV_pin annotation (
    extent=[-96,64; -86,76],
    layer="icon",
    Placement(transformation(extent={{-106,44},{-96,56}}, rotation=0),
        iconTransformation(extent={{-106,44},{-96,56}})));
  OMLET.Interfaces.Signal_pin dV1_pin annotation (
    extent=[-96,34; -86,46],
    layer="icon",
    Placement(transformation(extent={{-106,14},{-96,26}}, rotation=0),
        iconTransformation(extent={{-106,14},{-96,26}})));
  OMLET.Interfaces.Signal_pin dfsys_pin annotation (
    extent=[-96,4; -86,16],
    layer="icon",
    Placement(transformation(extent={{-106,-16},{-96,-4}}, rotation=0),
        iconTransformation(extent={{-106,-16},{-96,-4}})));
  OMLET.Interfaces.Signal_pin dfU_pin annotation (
    extent=[-96,-26; -86,-14],
    layer="icon",
    Placement(transformation(extent={{-106,-46},{-96,-34}}, rotation=0),
        iconTransformation(extent={{-106,-46},{-96,-34}})));
  OMLET.Interfaces.Signal_pin dIL_pin annotation (
    extent=[-96,-56; -86,-44],
    layer="icon",
    Placement(transformation(extent={{-106,-70},{-96,-58}}, rotation=0),
        iconTransformation(extent={{-106,-70},{-96,-58}})));
  OMLET.Interfaces.Signal_pin out_pin annotation (
    extent=[86,2; 96,22],
    layer="icon",
    Placement(transformation(extent={{134,-10},{144,10}},rotation=0),
        iconTransformation(extent={{134,-10},{144,10}})));
  OMLET.Basic.Logic.Summator_2 Summator1 annotation (extent=[-44,-32; -30,-12],
      Placement(transformation(extent={{-48,-22},{-34,-2}}, rotation=0)));
  OMLET.Basic.Logic.Summator_4 summator_4_1
    annotation (Placement(transformation(extent={{44,-16},{60,18}})));
  OMLET.Basic.Logic.Summator_2 summator_2_1
    annotation (Placement(transformation(extent={{-18,36},{2,56}})));
  OMLET.Basic.Logic.Transfer_Function AngleDeviation(b={K0delta,0}, a={T0delta,
        1}) annotation (extent=[-74,-102; -27.3333,-55.3333], Placement(
        transformation(extent={{-84,-114},{-37.3333,-67.3333}}, rotation=0)));
  Interfaces.Signal_pin dDelta_pin annotation (
    extent=[-96,-56; -86,-44],
    layer="icon",
    Placement(transformation(extent={{-106,-96},{-96,-84}}, rotation=0),
        iconTransformation(extent={{-106,-94},{-96,-82}})));
  OMLET.Basic.Logic.Summator_2 summator_2_2
    annotation (Placement(transformation(extent={{-10,-84},{10,-64}})));
equation
  connect(dfsys_pin, FrequencyBlockD.inp) annotation (points=[-91, 10; -
        79.5467, 0.666667], Line(points={{-101,-10},{-100,-9.33335},{-90.6667,-9.33335}}));
  connect(dfU_pin, FrequencyBlockU.inp) annotation (points=[-91, -20; -
        78.94, -39.6667], Line(points={{-101,-40},{-101,-39.6667},{-90,-39.6667}}));
  connect(FrequencyBlockD.out, Summator1.inp1) annotation (points=[-
        51.4667, 0.666667; -42.88, -18], Line(points={{-56,-9.33335},{-56,-10},{
          -52,-10},{-52,-7.8},{-48,-7.8}}));
  connect(FrequencyBlockU.out, Summator1.inp2) annotation (points=[-51.4,
        -39.6667; -42.88, -26], Line(points={{-56,-39.6667},{-56,-38},{-48,-38},
          {-48,-16}}));
  connect(dIL_pin, CurrentDeviation.inp) annotation (points=[-91,-50; -69.8,-78.6667],
      Line(points={{-101,-64},{-100,-64.6667},{-84,-64.6667}}));
  connect(Summator1.out, FrequencyDeviation.inp) annotation (points=[-
        31.12, -22; -24.58, -22], Line(points={{-34,-12},{-34,-16},{-18,-16}}));
  connect(FrequencyDerivative.inp, FrequencyDeviation.inp) annotation (
      points=[-21.5467, 4.33333; -24.58, -22], Line(points={{-18.6667,8.33335},{
          -26,8.33335},{-26,-16},{-18,-16}}));
  connect(VoltageDerivative.inp, dV1_pin) annotation (points=[-69.1333,
        40.6667; -91, 40], Line(points={{-85.3333,20.6667},{-86,20},{-101,20}}));
  connect(VoltageDeviation.inp, dV_pin) annotation (points=[-69.8, 80.6667;
          -91, 70], Line(points={{-86,52.6667},{-86,50},{-101,50}}));
  when initial() then
    reinit(FrequencyBlockU.x[1], DL0);
    //     reinit(FrequencyDeviation.x[1],DL0);
    //     reinit(FrequencyDerivative.x[1],DL0);
  end when;

  connect(SimpleExciter.out, out_pin) annotation (Line(points={{121.333,0.33335},
          {130,0.33335},{130,0},{139,0}},  color={0,0,0}));
  connect(FrequencyDeviation.out, summator_4_1.inp3) annotation (Line(
        points={{20,-16},{38,-16},{38,-2.4},{44,-2.4}},
        color={0,0,0}));
  connect(FrequencyDerivative.out, summator_4_1.inp2) annotation (Line(
        points={{16,8.33335},{40,8.33335},{40,5.42},{44,5.42}},  color={0,
          0,0}));
  connect(summator_2_1.out, summator_4_1.inp1) annotation (Line(points={{2,46},{
          38,46},{38,13.24},{44,13.24}},        color={0,0,0}));
  connect(VoltageDerivative.out, summator_2_1.inp2) annotation (Line(
        points={{-38.6667,20.6667},{-22,20.6667},{-22,42},{-18,42}},
                color={0,0,0}));
  connect(VoltageDeviation.out, summator_2_1.inp1) annotation (Line(
        points={{-39.3333,52.6667},{-22,52.6667},{-22,50.2},{-18,50.2}},
        color={0,0,0}));
  connect(summator_4_1.out, SimpleExciter.inp) annotation (Line(
      points={{60,1},{60,0.33335},{72,0.33335}},
      color={0,0,0}));
  connect(dDelta_pin, AngleDeviation.inp) annotation (Line(
      points={{-101,-90},{-92,-90},{-92,-90.6667},{-84,-90.6667}},
      color={0,0,0}));
  connect(CurrentDeviation.out, summator_2_2.inp1) annotation (Line(points={{
          -37.3333,-64.6667},{-16,-64.6667},{-16,-69.8},{-10,-69.8}},
                                                             color={0,0,0}));
  connect(AngleDeviation.out, summator_2_2.inp2) annotation (Line(points={{
          -37.3333,-90.6667},{-16,-90.6667},{-16,-78},{-10,-78}},
                                                         color={0,0,0}));
  connect(summator_2_2.out, summator_4_1.inp4) annotation (Line(points={{10,-74},
          {38,-74},{38,-18},{40,-18},{40,-10.22},{44,-10.22}}, color={0,0,0}));
  annotation (
    Coordsys(
      extent=[-100, -100; 100, 100],
      grid=[2, 2],
      component=[20, 20]),
    Window(
      x=0.32,
      y=0.06,
      width=0.6,
      height=0.82),
    Icon(
      coordinateSystem(
        preserveAspectRatio=false,
        preserveOrientation=false,
        extent={{-100,-100},{140,80}},
        grid={2,2},
        initialScale=0),
      graphics={
        Rectangle(
          extent={{-68,72},{104,-100}},
          lineColor={0,0,255},
          lineThickness=1),
        Text(extent={{-4,20},{40,-16}},
          textString="CSR",
          textColor={0,0,0}),
        Text(extent={{-14,-4},{52,-26}}, textString=
                                             "regulator"),
        Line(
          points={{-68,-10},{-98,-10}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{-68,-40},{-100,-40}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{-68,20},{-98,20}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{-68,50},{-98,50}},
          color={0,0,255},
          thickness=1),
        Text(extent={{-64,106},{96,74}},
          textColor={0,0,0},
          textString="%name"),
        Line(
          points={{138,0},{104,0}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{-68,-64},{-98,-64}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{-68,-88},{-98,-88}},
          color={0,0,255},
          thickness=1)},
      Rectangle(extent=[-68, 80; 66, -60], style(thickness=2)),
      Text(extent=[-42, 60; 40, -18], string="Excitation"),
      Text(extent=[-36, 34; 34, -32], string="regulator"),
      Line(points=[-68, 10; -88, 10], style(thickness=2)),
      Line(points=[-68, -20; -88, -20], style(thickness=2)),
      Line(points=[-68, -50; -88, -50], style(thickness=2)),
      Line(points=[-68, 40; -88, 40], style(thickness=2)),
      Line(points=[-68, 70; -88, 70], style(thickness=2)),
      Text(extent=[-84, -62; 76, -94], string="%name"),
      Line(points=[86, 12; 66, 12], style(thickness=2))),
    Diagram(coordinateSystem(extent={{-100,-100},{140,80}}),  graphics={
        Text(
          extent={{-38,66},{-28,56}},
          textColor={0,0,0},
          textString="ΔU"),
        Text(
          extent={{-40,36},{-28,24}},
          textColor={0,0,0},
          textString="ΔU'"),
        Text(
          extent={{-46,-36},{-34,-46}},
          textColor={0,0,0},
          textString="ΔF"),
        Text(
          extent={{-66,14},{-54,4}},
          textColor={0,0,0},
          textString="ΔF'"),
        Text(
          extent={{-32,-54},{-20,-64}},
          textColor={0,0,0},
          textString="ΔIL"),
        Text(
          extent={{-34,-78},{-22,-88}},
          textColor={0,0,0},
          textString="Δδ")}),
    Documentation(info="<html>
<p>The standart model of Automatic Voltage Regulator (AVR). </p>
<p>Стандартная модель автоматического регулятора возбуждения. </p>
</html>"));
end CSR_regulator;
