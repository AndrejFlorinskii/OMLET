within OMLET.Basic.FACTS;
model Controllable_shunt_reactor
  outer SysData sysData;

  parameter Boolean inService = true "CSR topological condition";

  parameter Real Qn_set = 50 "CSR Q set value, Mvar";
  parameter Real Qmin = 1 "CSR Q min value, Mvar";
  parameter Real Qmax = 100 "CSR Q max value, Mvar";

  parameter Real Bn(fixed=false);
  parameter Real Bmin(fixed=false);
  parameter Real Bmax(fixed=false);

  parameter Real Sbaz=sysData.Sbaz "Bazic power, MVA";
  parameter Real Ut=330 "Voltage set, kV";
  parameter Real Unom=330 "Nominal Voltage, kV";
  parameter Real UR0(fixed=false);
  parameter Real IL0=0 "Current set, A";
  parameter Real DeltaSum0=0 "Angle set, rad";


  Real Udn, Uqn, Iqn, Idn;
  Real Pn, Qn;
  Real Bnn, dBp;
  Real dUr, u_delta, dWu, dWf, dIL, dDelta;
  constant Real pi=4*atan(1);
  constant Real Wc=120*pi;
  input Real Ssys "system slip";

  Interfaces.Pin_v2 inp
    annotation (Placement(transformation(extent={{-10,90},{10,110}})));
  Interfaces.Signal_pin dU_pin annotation (Placement(transformation(extent={{90,38},
            {110,58}}),     iconTransformation(extent={{90,38},{110,58}})));
  Interfaces.Signal_pin dIL_pin annotation (Placement(transformation(extent={{90,-34},
            {110,-14}}),      iconTransformation(extent={{90,-34},{110,-14}})));
  Interfaces.Signal_pin dDelta_pin annotation (Placement(transformation(extent={{90,-58},
            {110,-38}}),            iconTransformation(extent={{90,-58},{110,-38}})));
  Interfaces.Signal_pin dWu_pin annotation (Placement(transformation(extent={{90,14},
            {110,34}}),    iconTransformation(extent={{90,14},{110,34}})));
  Interfaces.Signal_pin dWf_pin annotation (Placement(transformation(extent={{90,-10},
            {110,10}}),     iconTransformation(extent={{90,-10},{110,10}})));

  Interfaces.Signal_pin dB_pin annotation (Placement(transformation(extent={{-70,
            -108},{-50,-88}}), iconTransformation(extent={{-70,-108},{-50,-88}})));
initial equation
  UR0 = Ut/Unom;

  // calculating conductivity from power
  Bn = if not inService then -0.00001 else
  -Qn/Sbaz;
  Bmin = if not inService then -0.00001 else
  -Qmin/Sbaz;
  Bmax = if not inService then -0.00001 else
  -Qmax/Sbaz;


equation
  Pn =  Uqn*Iqn + Udn*Idn;
  Qn = -Uqn*Idn + Udn*Iqn;
  Idn =  Uqn*Bnn;
  Iqn = -Udn*Bnn;

  u_delta = atan2(Udn, Uqn);

  Bnn = if      (Bn+dBp)>Bmax then Bmax
        else if (Bn+dBp)<Bmin then Bmin
 else
     Bn+dBp;

  dUr = sqrt(Udn^2 + Uqn^2) - UR0;
  dWu = Wc*Ssys;
  dWf = if Uqn > 0.0 or Uqn < 0.0 then atan2(Udn, Uqn) else atan2(Udn, 0.001);
  dDelta = u_delta - DeltaSum0;
  dIL = sqrt(Idn^2 + Iqn^2) - IL0;

  dBp = dB_pin.Signal;
  dU_pin.Signal = dUr;
  dWu_pin.Signal = dWu;
  dWf_pin.Signal = dWf;
  dIL_pin.Signal = dIL;
  dDelta_pin.Signal = dDelta;

  //-----connector-----
  inp.Vd = Udn;
  inp.Vq = Uqn;

  inp.Id = -Idn;
  inp.Iq = -Iqn;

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
          points={{-60,-40},{62,46}},
          color={0,0,0},
          thickness=1),
        Line(
          points={{62,46},{52,46}},
          color={0,0,0},
          thickness=1),
        Line(
          points={{62,46},{60,36}},
          color={0,0,0},
          thickness=1),
        Rectangle(
          extent={{100,48},{80,-52}},
          lineColor={244,125,35},
          lineThickness=1),
        Line(
          points={{-18,0},{22,0}},
          color={244,125,35},
          thickness=1,
          origin={62,0},
          rotation=180),
        Line(
          points={{-4,-2},{4,2}},
          color={244,125,35},
          thickness=1,
          origin={76,-2},
          rotation=180),
        Line(
          points={{-4,2},{4,-2}},
          color={244,125,35},
          thickness=1,
          origin={76,2},
          rotation=180),
        Line(
          points={{-30,0},{22,0}},
          color={244,125,35},
          thickness=1,
          origin={-60,-62},
          rotation=90),
        Line(
          points={{-4,-2},{4,2}},
          color={244,125,35},
          thickness=1,
          origin={-58,-44},
          rotation=90),
        Line(
          points={{-4,2},{4,-2}},
          color={244,125,35},
          thickness=1,
          origin={-62,-44},
          rotation=90)}),                                        Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end Controllable_shunt_reactor;
