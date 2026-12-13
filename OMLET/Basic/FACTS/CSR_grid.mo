within OMLET.Basic.FACTS;
model CSR_grid
  Controllable_shunt_reactor controllable_shunt_reactor(
    inService=inService,
    Qn_set=Qn_set,
    Qmin=Qmin,
    Qmax=Qmax,
    Sbaz=Sbaz,
    Ut=Ut,
    Unom=Unom,
    IL0=IL0,
    DeltaSum0=DeltaSum0)
    annotation (Placement(transformation(extent={{-108,-66},{4,66}})));
  Excitation_systems.Regulators.CSR_regulator cSR_regulator(
    K0u=K0u,
    K1u=K1u,
    K0w=K0w,
    K1w=K1w,
    K0IL=K0IL,
    K0delta=K0delta,
    DL0=DL0,
    Tokp=Tokp) annotation (Placement(transformation(
        extent={{-54,-49},{54,49}},
        rotation=0,
        origin={82,13})));
  Interfaces.Pin_v2 pin_v2_1
    annotation (Placement(transformation(extent={{-10,90},{10,110}})));
  parameter Real K0u=10 "Voltage deviation control coefficient";
  parameter Real K1u=0 "Voltage derivative control coefficient";
  parameter Real K0w=0 "Frequency deviation control coefficient";
  parameter Real K1w=0 "Frequency derivative control coefficient";
  parameter Real K0IL=0 "Line current deviation control coefficient";
  parameter Real K0delta=0 "Angle deviation control coefficient";
  parameter Real DL0=0;
  parameter Real Tokp=0.05 "The main channel of regulation time constant";
  parameter Boolean inService=true "CSR topological condition";
  parameter Real Qn_set=50 "CSR Q set value, Mvar";
  parameter Real Qmin=1 "CSR Q min value, Mvar";
  parameter Real Qmax=100 "CSR Q max value, Mvar";
  parameter Real Sbaz=controllable_shunt_reactor.sysData.Sbaz
    "Bazic power, MVA";
  parameter Real Ut=330 "Voltage set, kV";
  parameter Real Unom=330 "Nominal Voltage, kV";
  parameter Real IL0=0 "Current set, A";
  parameter Real DeltaSum0=0 "Angle set, rad";
equation
  connect(controllable_shunt_reactor.inp, pin_v2_1) annotation (Line(points={{
          -52,66},{-52,86},{0,86},{0,100}}, color={28,108,200}));
  connect(controllable_shunt_reactor.dU_pin, cSR_regulator.dV_pin) annotation (
      Line(
      points={{4,31.68},{20,31.68},{20,45.6667},{27.55,45.6667}},
      color={255,255,0},
      thickness=0.5));
  connect(cSR_regulator.dV1_pin, cSR_regulator.dV_pin) annotation (Line(
      points={{27.55,29.3333},{20,29.3333},{20,45.6667},{27.55,45.6667}},
      color={255,255,0},
      thickness=0.5));
  connect(controllable_shunt_reactor.dWu_pin, cSR_regulator.dfsys_pin)
    annotation (Line(
      points={{4,15.84},{20,15.84},{20,13},{27.55,13}},
      color={255,255,0},
      thickness=0.5));
  connect(controllable_shunt_reactor.dWf_pin, cSR_regulator.dfU_pin)
    annotation (Line(
      points={{4,0},{20,0},{20,-3.33333},{27.55,-3.33333}},
      color={255,255,0},
      thickness=0.5));
  connect(controllable_shunt_reactor.dIL_pin, cSR_regulator.dIL_pin)
    annotation (Line(
      points={{4,-15.84},{6,-16.4},{27.55,-16.4}},
      color={255,255,0},
      thickness=0.5));
  connect(cSR_regulator.dDelta_pin, controllable_shunt_reactor.dDelta_pin)
    annotation (Line(
      points={{27.55,-29.4667},{12,-29.4667},{12,-31.68},{4,-31.68}},
      color={255,255,0},
      thickness=0.5));
  connect(cSR_regulator.out_pin, controllable_shunt_reactor.dB_pin) annotation (
     Line(
      points={{135.55,18.4444},{144,18.4444},{144,-78},{-85.6,-78},{-85.6,
          -64.68}},
      color={255,255,0},
      thickness=0.5));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Line(
          points={{0,44},{0,94}},
          color={0,0,0},
          thickness=1),
        Text(extent={{-96,-60},{104,-96}},
          textColor={0,0,0},
          textString="%name"),
        Line(
          points={{-40,4},{0,4}},
          color={0,0,0},
          thickness=1),
        Line(
          points={{0,4},{0,-52}},
          color={0,0,0},
          thickness=1),
        Line(
          points={{-6,56},{38,48}},
          pattern=LinePattern.None,
          thickness=1),
        Ellipse(
          extent={{-40,40},{40,-40}},
          lineColor={0,0,0},
          startAngle=0,
          endAngle=270,
          closure=EllipseClosure.None,
          rotation=90,
          lineThickness=1,
          origin={0,4}),
        Line(
          points={{-20,-52},{20,-52}},
          color={0,0,0},
          thickness=1),
        Line(
          points={{-12,-58},{12,-58}},
          color={0,0,0},
          thickness=1),
        Line(
          points={{-6,-64},{6,-64}},
          color={0,0,0},
          thickness=1),
        Line(
          points={{-48,-32},{52,38}},
          color={0,0,0},
          thickness=1),
        Line(
          points={{52,38},{42,38}},
          color={0,0,0},
          thickness=1),
        Line(
          points={{52,38},{48,28}},
          color={0,0,0},
          thickness=1)}), Diagram(coordinateSystem(preserveAspectRatio=false)));
end CSR_grid;
