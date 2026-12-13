within OMLET.Basic.Generators;
model Equation_motion_grid

  OMLET.Interfaces.Pin_v2 inp annotation (
    extent=[78,-4; 98,16],
    layer="icon",
    Placement(transformation(extent={{90,-10},{110,10}}, rotation=0),
        iconTransformation(extent={{90,-10},{110,10}})));
  Turbines.ASR_Regulator_ ASC_Regulator_1(Sigma=Sigma, Tauc=Tauc)
    annotation (Placement(transformation(extent={{-86,-28},{-22,34}})));

  parameter Real Ut=1 "ARV voltage reference value"
  annotation(Dialog(tab="General"), HideResult=true);

  parameter Real X1d_p=0.3016 "D-axis transient reactance"
  annotation(Dialog(tab="Synchronous machine"), HideResult=true);

  parameter Real Mtmax=1.1 "Turbine overloading coefficient"
  annotation(Dialog(tab="Turbine"), HideResult=true);
  parameter Real Mtmin=0 "Turbine minimum-loading coefficient"
    annotation(Dialog(tab="Turbine"), HideResult=true);

  parameter Real Sigma=0.0001 "Slip deviation control coefficient"
    annotation(Dialog(tab="Turbine"), HideResult=true);
  parameter Real Tauc=0.0001 "Slip deviation time constant"
    annotation(Dialog(tab="Turbine"), HideResult=true);

  parameter Boolean displayPowerFlow=true "Display power flow"
  annotation(Dialog(tab="General"), HideResult=true);

  parameter Real Sbaz=G.sysData.Sbaz "Bazis power, MWA"
  annotation(Dialog(tab="General"), HideResult=true);
  parameter Real fbaz=G.sysData.fbaz "Bazic frequency, Hz"
  annotation(Dialog(tab="General"), HideResult=true);
  parameter Real cosfi_nom=0.9 "Nominal maschine power coefficient, p.u."
  annotation(Dialog(tab="Synchronous machine"), HideResult=true);
  parameter Real Pnom=500 "Set PV-generator power"
  annotation(Dialog(tab="Synchronous machine"), HideResult=true);
  parameter Real Ugnom=20 "Nominal voltage"
  annotation(Dialog(tab="Synchronous machine"), HideResult=true);
  parameter Real Tj_p=7 "Inertia coefficient"
  annotation(Dialog(tab="Synchronous machine"), HideResult=true);

  OMLET.Basic.Generators.Equation_motion_mashine G(
    pq_table=pq_table,
    inService_G=inService_G,
    TgenOff=TgenOff,
    dTgenOff=dTgenOff,
    Q_limit_cond=Q_limit_cond,
    Sbaz=Sbaz,
    fbaz=fbaz,
    Pg=Pg,
    Ut=Ut,
    Pnom=Pnom,
    Ugnom=Ugnom,
    cosfi_nom=cosfi_nom,
    Kd=Kd,
    X1d_p=X1d_p,
    Tj_p=Tj_p,
    Mtmax=Mtmax,
    Mtmin=Mtmin,
    TregOff=TregOff,
    Ti_q=Ti_q,
    Delta_U_max=Delta_U_max,
    U_min_limit=U_min_limit,
    U_max_limit=U_max_limit,
    Kp_q=Kp_q)
    annotation (Placement(transformation(extent={{8,-22},{64,32}})));
  parameter Data.PQ_CapabilityTable pq_table=OMLET.Data.TVV_500_2
  annotation(Dialog(tab="Synchronous machine"), HideResult=true);
  parameter Real Pg=500 "Active power, MW"
  annotation(Dialog(tab="General"), HideResult=true);
  parameter Real Kd=5 "Damping coefficient"
  annotation(Dialog(tab="Synchronous machine"), HideResult=true);
  parameter Real TgenOff=1000 "Time of generator's disconnection, s"
  annotation(Dialog(tab="General"), HideResult=true);
  parameter Real dTgenOff=10 "Duration of generator's disconnection, s"
  annotation(Dialog(tab="General"), HideResult=true);
  parameter Real TregOff=50 "Turbine speed regulator off-time, s"
  annotation(Dialog(tab="Turbine"), HideResult=true);
  parameter Boolean inService_G=true "Generator topological condition"
  annotation(Dialog(tab="General"), HideResult=true);
  parameter Boolean Q_limit_cond=true "Q-limits on(off)"
  annotation(Dialog(tab="PQ_limits"), HideResult=true);
  parameter Real Ti_q=3.0 "Intagrator time constant, s"
  annotation(Dialog(tab="PQ_limits"), HideResult=true);
  parameter Real U_min_limit=0.85
    "The absolute minimum setting of the exciter, p.u."
    annotation(Dialog(tab="PQ_limits"), HideResult=true);
  parameter Real Delta_U_max=0.15 "Maximum permissible setpoint offset, p.u."
  annotation(Dialog(tab="PQ_limits"), HideResult=true);
  parameter Real U_max_limit=1.15
    "The absolute maximum of the exciter setpoint, p.u."
    annotation(Dialog(tab="PQ_limits"), HideResult=true);
  parameter Real Kp_q=0.15 "Unloading force coefficient, p.u."
  annotation(Dialog(tab="PQ_limits"), HideResult=true);
initial equation
    ASC_Regulator_1.out_pin.Signal = G.Me;

equation

  connect(G.slip_pin, ASC_Regulator_1.ds_pin) annotation (Line(
      points={{36,32.54},{36,40},{-90,40},{-90,0.52},{-86.2667,0.52}},
      color={255,255,0},
      thickness=0.5));
  connect(ASC_Regulator_1.out_pin, G.Mt_pin) annotation (Line(
      points={{-22.2667,3},{-22.2667,4},{-2,4},{-2,5},{7.44,5}},
      color={255,255,0},
      thickness=0.5));
  connect(G.Stator_pin, inp) annotation (Line(points={{64,5},{84,5},{84,0},{100,
          0}}, color={28,108,200}));
  connect(G.Mu0_pin, ASC_Regulator_1.Mu0_pin) annotation (Line(
      points={{47.76,32},{47.76,44},{28,44},{28,38},{-86,38},{-86,32},{-88,32},
          {-88,14.78},{-86.2667,14.78}},
      color={255,255,0},
      thickness=0.5));

  annotation (
    Coordsys(
      extent=[-100, -100; 100, 100],
      grid=[2, 2],
      component=[20, 20]),
    Icon(
      coordinateSystem(
        preserveAspectRatio=false,
        preserveOrientation=false,
        extent={{-120,-100},{100,100}},
        grid={2,2},
        initialScale=0),
      graphics={
        Ellipse(extent={{-74,68},{72,-68}}, lineColor={0,0,255},
          lineThickness=1),
        Text(extent={{-78,96},{74,70}},
          textColor={0,0,0},
          textString="%name"),
        Line(points={{94,0},{72,0}}, color={0,0,255},
          thickness=1),
          Text(
          textString=DynamicSelect("P MW", String(G.Pgen, significantDigits=3) + " MW"),
          visible=displayPowerFlow,
          extent={{-96,-70},{102,-108}},
          textColor={0,168,6}),
        Text(
          textString=DynamicSelect("Q MVar", String(G.Qgen, significantDigits=3) + " MVar"),
          visible=displayPowerFlow,
          extent={{-94,-100},{104,-138}},
          textColor={102,44,145}),
        Ellipse(
          extent={{-25,26},{25,-26}},
          lineColor={0,0,255},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.None,
          closure=EllipseClosure.None,
          startAngle=0,
          endAngle=180,
          origin={-25,-3.55271e-15},
          rotation=180),
        Ellipse(
          extent={{-25,26},{25,-26}},
          lineColor={0,0,255},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.None,
          closure=EllipseClosure.None,
          startAngle=0,
          endAngle=180,
          origin={25,0},
          rotation=360)},
      Ellipse(extent=[-74, 72; 72, -58]),
      Text(extent=[-44, 54; 46, 20], string="Gen."),
      Text(extent=[-50, 22; 50, -4], string="with ARV"),
      Text(extent=[-78, -58; 74, -84], string="%name"),
      Line(points=[80, 6; 72, 6]),
      Text(extent=[-50, -4; 50, -30], string="control")),
    Window(
      x=0.28,
      y=0.01,
      width=0.6,
      height=0.88),
    Documentation(info="<html>
<p>Infinite bus model. </p>
<p>Модель шин бесконечной мощности. </p>
</html>"),
    Diagram(coordinateSystem(extent={{-120,-100},{100,100}})));
end Equation_motion_grid;
