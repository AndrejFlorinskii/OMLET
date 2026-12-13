within OMLET.Basic.Generators;
model SM_without_exciter
  outer SysData sysData;

  parameter Real Pg=500 "Active power set, MW"
  annotation(Dialog(tab="General"));
  parameter Real Pnom=500 "Nominal active power, MW"
  annotation(Dialog(tab="General"));
  parameter Real Ut=20 "ARV voltage set, kV"
  annotation(Dialog(tab="General"));
  parameter Real Ugnom=20 "Nominal stator voltage, kV"
  annotation(Dialog(tab="General"));
  parameter Real cosfi_nom=0.85 "Nominal power coefficient, p.u."
  annotation(Dialog(tab="General"));
  parameter Real Ignom(fixed=false) "stator nominal current, kA";

  // PQ limits
  parameter OMLET.Data.PQ_CapabilityTable pq_table=OMLET.Data.PQ_without_limits "PQ-diagram table"
  annotation(Dialog(tab="General"));
  parameter Boolean Q_limit_cond = true "Q-limits on(off)"
  annotation(Dialog(tab="General"));

  // Basic parameters
  parameter Real Sbaz=sysData.Sbaz "Bazic power, MWA"
  annotation(Dialog(tab="General"));
  parameter Real fbaz=sysData.fbaz "Bazic frequency, Hz"
  annotation(Dialog(tab="General"));

  // Topological condition
  parameter Boolean inService_G = true "Generator topological condition"
  annotation(Dialog(tab="General"));
  parameter Real TgenOff=1000 "Time of generator's disconnection, s"
  annotation(Dialog(tab="General"));
  parameter Real dTgenOff=10 "Duration of generator's disconnection, s"
  annotation(Dialog(tab="General"));
  parameter Real TkzOn=1000 "Generators dropping on-time, s"
  annotation(Dialog(tab="General"));
  parameter Real Pg_new=100 "New power of power plant, MW"
  annotation(Dialog(tab="General"));

  //Dynamic parmeters
  parameter Real Xd_p=1.869 "D-axis synchronous reactance, p.u."
  annotation(Dialog(tab="Synchronous machine"));
  parameter Real Xq_p=1.869 "Q-axis synchronous reactance, p.u."
  annotation(Dialog(tab="Synchronous machine"));
  parameter Real Xs_p=0.194 "Leakage reactance of stator winding, p.u."
  annotation(Dialog(tab="Synchronous machine"));
  parameter Real X1d_p=0.3016 "D-axis transient reactance, p.u."
  annotation(Dialog(tab="Synchronous machine"));
  parameter Real X2d_p=0.2337 "D-axis subtransient reactance, p.u."
  annotation(Dialog(tab="Synchronous machine"));
  parameter Real X2q_p=0.2337 "Q-axis subtransient reactance, p.u."
  annotation(Dialog(tab="Synchronous machine"));
  parameter Real Tj_p=7 "Inertia coefficient, s"
  annotation(Dialog(tab="Synchronous machine"));
  parameter Real Td0=10 "D-axis transient time constant, s"
  annotation(Dialog(tab="Synchronous machine"));
  parameter Real T2d0_p=0.02 "D-axis subtransient time constant, s"
  annotation(Dialog(tab="Synchronous machine"));
  parameter Real T2q0_p=0.05 "Q-axis subtransient time constant, s"
  annotation(Dialog(tab="Synchronous machine"));
  parameter Real Kd=0 "damping coefficient"
  annotation(Dialog(tab="Synchronous machine"));
  parameter Real Ra=0.001 "active resistance of generator stator winding"
  annotation(Dialog(tab="Synchronous machine"));

  // Turbine parameters
  parameter Real TregOff=50 "Turbine speed regulator off-time, s"
  annotation(Dialog(tab="Turbine"));
  parameter Real Mtmax=1.1 "Turbine overloading coefficient, p.u."
  annotation(Dialog(tab="Turbine"));
  parameter Real Mtmin=0 "Turbine minimum-loading coefficient, p.u."
  annotation(Dialog(tab="Turbine"));

  // PQ limits general
  parameter Real Ti_q = 3.0 "Intagrator time constant, s"
  annotation(Dialog(tab="PQ_limits"));
  parameter Real Delta_U_max = 0.15 "Maximum permissible setpoint offset, p.u."
  annotation(Dialog(tab="PQ_limits"));
  parameter Real U_min_limit = 0.85 "The absolute minimum setting of the exciter, p.u."
  annotation(Dialog(tab="PQ_limits"));
  parameter Real U_max_limit = 1.15 "The absolute maximum of the exciter setpoint, p.u."
  annotation(Dialog(tab="PQ_limits"));
  parameter Real Kp_q = 0.15 "Unloading force coefficient, p.u."
  annotation(Dialog(tab="PQ_limits"));

  // Input variables
  input Real DeltaIJ;
  input Real Ssys "system slip";

  //------------------------------------------------------------------------------------
  parameter Real Wc=2*PI*fbaz "frequency of electric current fluctuations";

protected
  constant Real PI=4*atan(1) "PI-constant";

  // Connector's variables
  Real dUtr "voltage deviation";
  Real dWu "frequency deviation";
  Real dIf "current deviation";
  Real dWf "frequency deviation";
  Real Er "exciter electromotive force";
  Real Mt_pp "Turbine rotation moment actual value";

  // Parameters for initialization
  parameter Real EQ(fixed=false) "Auxiliaire EMF of salient-pole generator";
  parameter Real Dg(fixed=false) "Generator power angle";
  parameter Real Uq(fixed=false) "D-axis ARV voltage reference value";
  parameter Real Ud(fixed=false) "Q-axis ARV voltage reference value";
  parameter Real Id(fixed=false) "D-axis stator current value";
  parameter Real Iq(fixed=false) "Q-axis stator current value";
  parameter Real Eiq(fixed=false) "synchronous stator EMF";
  parameter Real Ir(fixed=false) "field winding current";
  parameter Real Uf(fixed=false) "field winding voltage";
  parameter Real Eq(fixed=false) "EMF of generator";
  parameter Real Er0(fixed=false) "EMF of generator initial value";
  parameter Real PsiR(fixed=false) "field winding flow coupling initial value";
  parameter Real PsiRD(fixed=false) "D-axis damper winding flow coupling initial value";
  parameter Real PsiRQ(fixed=false) "Q-axis damper winding flow coupling initial value";
  parameter Real Qg(fixed=false) "Reactive power, MVAR";
  parameter Real Mu0(fixed=false) "Turbine rotation moment initial value";

  // Main resistances, p.u. base
  Real Xd "D-axis synchronous reactance actual value";
  Real Xq "Q-axis synchronous reactance actual value";
  Real Xs "Leakage reactance actual value";
  Real X1d "D-axis transient reactance actual value";
  Real X2d "D-axis subtransient reactance actual value";
  Real X2q "Q-axis subtransient reactance actual value";
  Real Rs "Sum resistance of stator winding and step-up transformer";
  Real Rf "Active resistance of field winding actual value";
  Real R1d "Active resistance of d-axis damper winding actual value";
  Real R1q "Active resistance of q-axis damper winding actual value";

  // Add resistances, p.u. base
  Real Xad "D-axis resistance to mutual induction";
  Real Xaq "Q-axis resistance to mutual induction";
  Real X2dt "D-axis subtransient reactance of generator and transformer";
  Real X2qt "Q-axis subtransient reactance of generator and transformer";
  Real Xsf "Leakage reactance of field winding";
  Real Xs1d "D-axis leakage reactance of damping winding";
  Real Xs1q "Q-axis leakage reactance of damping winding";
  Real X1 "interim reactance в„–1";
  Real X2 "interim reactance в„–2";
  Real X3 "interim reactance в„–3";
  Real Rf_p "Active resistance of field winding, p.u.";
  Real R1d_p "Active resistance of d-axis damper winding, p.u.";
  Real R1q_p "Active resistance of q-axis damper winding, p.u.";

  // Grid output variables
  Real UdG, UqG, IdG, IqG;
public
  Real Ugen "generator full voltage actual value, kV";
  Real Igen "generator stator current value, kA";
  Real Pgen "Generator active power actual value";
  Real Qgen "Generator reactive power actual value";
  // dq voltages, currents

  Real iq "Q-axis generator stator winding current actual value";
  Real id "D-axis generator stator winding current actual value";
protected
  Real ir "D-axis generator field winding current actual value";
  Real ird "D-axis generator damper winding current actual value";
  Real irq "Q-axis generator damper winding current actual value";
  Real ud "D-axis generator voltage actual value";
  Real uq "Q-axis generator voltage actual value";

  // Flux linkages
  Real Yad "D-axis flow coupling of mutual inductance";
  Real Yaq "Q-axis flow coupling of mutual inductance";
  Real Yr "field winding flow coupling actual value";
  Real Yrd "D-axis damper winding flow coupling actual value";
  Real Yrq "Q-axis damper winding flow coupling actual value";

  // Add EMF
  Real E11d "EMF, connected with d-axis damper winding";
  Real E11q "EMF, connected with q-axis damper winding";
  // Equations of motion variables
public
  Real s "generator slip";
  Real DGi "Generator power angle initial value";
  Real Me "electrical moment";
  Real Tj "Inertia coefficient actual value";
  Real f "frequency";

  // Mechanical moment limits
  Real MT_MAX "Turbine overloading coefficient actual value";
  Real MT_MIN "Turbine minimum-loading coefficient actual value";

  Real Uf_full "field winding voltage actual value";
  // P.u. mode parameters
protected
  parameter Real Ut_pu(fixed=false) "stator voltage, p.u.";
  parameter Real Pg_pu(fixed=false) "Active power, p.u.";
  parameter Real Qg_pu(fixed=false) "Reactive power, p.u.";

  // PQ regulator variables
  Real Delta_OEL(start = Ut_pu - 1.0);
  Real Delta_UEL(start = 0.0);
  Real U_ref_unclamped;
  Real U_ref_effect;
  Real error_Q_max;
  // PQ Limitation variables
public
  Real Qmax "Current limit of overexcitation, MVar";
  Real Qmin "Current limit of underexcitation, MVar";
  // Auxiliary variables for the interpolator (Modelica syntax requirement)
protected
  Real P_clipped_max "Sliced P for Qmax interpolation";
  Real P_clipped_min "Sliced P for Qmin interpolation";
  Integer i_max_dummy;
  Integer i_min_dummy;

public
  OMLET.Interfaces.Pin_v2 Stator_pin annotation (extent=[68,-8; 88,12],
      Placement(transformation(extent={{90,-10},{110,10}}, rotation=0),
        iconTransformation(extent={{90,-10},{110,10}})));
  OMLET.Interfaces.Signal_pin Ef_pin annotation (extent=[-90,-8; -70,12],
      Placement(transformation(extent={{-110,-10},{-90,10}}, rotation=0),
        iconTransformation(extent={{-110,-10},{-90,10}})));
  OMLET.Interfaces.Signal_pin dUtr_pin annotation (
    extent=[-60,66; -40,86],
    layer="icon",
    Placement(transformation(extent={{68,90},{88,110}},   rotation=0),
        iconTransformation(extent={{68,90},{88,110}})));
  OMLET.Interfaces.Signal_pin dWu_pin annotation (
    extent=[-26,66; -6,86],
    layer="icon",
    Placement(transformation(extent={{-26,90},{-6,110}},  rotation=0),
        iconTransformation(extent={{-26,90},{-6,110}})));
  OMLET.Interfaces.Signal_pin dWf_pin annotation (
    extent=[6,66; 26,86],
    layer="icon",
    Placement(transformation(extent={{6,90},{26,110}},   rotation=0),
        iconTransformation(extent={{6,90},{26,110}})));
  OMLET.Interfaces.Signal_pin dIf_pin annotation (
    extent=[40,66; 60,86],
    layer="icon",
    Placement(transformation(extent={{-58,90},{-38,110}},
                                                        rotation=0),
        iconTransformation(extent={{-58,90},{-38,110}})));
  OMLET.Interfaces.Signal_pin Ut_pin annotation (Placement(transformation(
          extent={{-90,90},{-70,110}}),
                                      iconTransformation(extent={{-90,90},
            {-70,110}})));
  Interfaces.Signal_pin       Er0_pin
    annotation (Placement(transformation(extent={{-112,66},{-92,86}}),
        iconTransformation(extent={{-112,66},{-92,86}})));
  Interfaces.Signal_pin       Ugen_pin
    annotation (Placement(transformation(extent={{38,90},{58,110}}),
        iconTransformation(extent={{38,90},{58,110}})));
  Interfaces.Signal_pin dIg_pin annotation (Placement(transformation(extent={{-112,28},
            {-92,48}}),      iconTransformation(extent={{-112,28},{-92,48}})));
  Interfaces.Signal_pin slip_pin annotation (Placement(transformation(extent={{-110,
            -80},{-90,-60}}),
                            iconTransformation(extent={{-110,-80},{-90,
            -60}})));
  Interfaces.Signal_pin Mu0_pin annotation (Placement(transformation(extent={{-110,
            -108},{-90,-88}}),iconTransformation(extent={{-110,-108},{-90,
            -88}})));
  Interfaces.Signal_pin Mt_pin annotation (Placement(transformation(extent={{-110,
            66},{-90,86}}), iconTransformation(extent={{-110,-48},{-90,-28}})));
initial equation
  // additional variables in p.u.
  Ut_pu = Ut/Ugnom;
  Pg_pu = Pg/Sbaz;
  Qg_pu = Qg/Sbaz;
  Ignom = Pnom/cosfi_nom/sqrt(3)/Ugnom;

  // equations of currents, voltages, and flux densities
  s = 0;
  f = 50;

  EQ = sqrt((Ut_pu + (Ra*Pg_pu + Xq*Qg_pu)/Ut_pu)^2 + ((Xq*Pg_pu - Ra*Qg_pu)/Ut_pu)^2);
  Dg = atan(((Xq*Pg_pu - Ra*Qg_pu)/Ut_pu)/(Ut_pu + (Ra*Pg_pu + Xq*Qg_pu)/Ut_pu));

  Uq = Ut_pu*cos(Dg);
  Ud = -Ut_pu*sin(Dg);

  PsiR = Eiq + Xsf*Ir;
  PsiRQ = -Ud - Iq*Xs - Id*Ra;
  PsiRD = Eiq;

  Ir = -Id + Eiq/Xad;
  Er0 = Eq;
  Er = Er0;
  Eiq = Uq - Id*Xs + Ra*Iq;
  Uf = Ir*Rf;
  Eq = Ir*Xad;

  if inService_G then
    Qg=min(Qmax, max(Qmin, Qgen));
    Pg=Pgen;
    Id = ((Uq - EQ)*Xq - Ra*Ud)/(Ra^2 + Xq^2);
    Iq = (-Ud - Ra*Id)/Xq;
    Mu0 = EQ*Iq;
    Mt_pp = Mu0;
    DGi = Dg;
    Yr = PsiR;
    Yrd = PsiRD;
    Yrq = PsiRQ;
  else
    Qg=0;
    Id = 0;
    Iq = 0;
    Mu0 = 0;
    DGi = 0;
    Yr = 0;
    Yrd = 0;
    Yrq = 0;
  end if;

equation

  // 1. EXTRAPOLATION PROTECTION (We limit Pgen to table boundaries so that math doesn't fly away)
  P_clipped_max = max(pq_table.P_max[1], min(Pgen, pq_table.P_max[end]));
  P_clipped_min = max(pq_table.P_min[1], min(Pgen, pq_table.P_min[end]));

   // 2. AUTOMATIC INTERPOLATION AT EACH CALCULATION STEP
  // The interpolate function returns a tuple (value of I, index_interval)
  (Qmax, i_max_dummy) = Modelica.Math.Vectors.interpolate(
    pq_table.P_max,
    pq_table.Qmax,
    P_clipped_max);

  (Qmin, i_min_dummy) = Modelica.Math.Vectors.interpolate(
    pq_table.P_min,
    pq_table.Qmin,
    P_clipped_min);

  // Realization of PQ-limits

  // 1. Upper limt (OEL): hold Delta_OEL in range [0, Delta_U_max]
  if (Delta_OEL <= 0.0 and (Qgen - Qmax) < 0.0) or (Delta_OEL >= Delta_U_max and (Qgen - Qmax) > 0.0) then
    der(Delta_OEL) = 0.0;
  else
    der(Delta_OEL) = ((Qgen - Qmax) / Sbaz) / Ti_q;
  end if;

  // 2. Lower limit (UEL): hold Delta_UEL in range [-Delta_U_max, 0]
  if (Delta_UEL >= 0.0 and (Qgen - Qmin) > 0.0) or (Delta_UEL <= -Delta_U_max and (Qgen - Qmin) < 0.0) then
    der(Delta_UEL) = 0.0;
  else
    der(Delta_UEL) = ((Qgen - Qmin) / Sbaz) / Ti_q;
  end if;

  error_Q_max = max(0.0, (Qgen - Qmax) / Sbaz);

  // 3. Intermediate set calculation
  U_ref_unclamped = Ut_pu - (Delta_OEL + Kp_q * error_Q_max) - Delta_UEL;

  // 4. Strict clamp (protection of loosing synchronism)
  U_ref_effect = if Q_limit_cond then max(U_min_limit, min(U_max_limit, U_ref_unclamped)) else Ut_pu;

  //-------------Calculated parameters of system----------------
  Xad = Xd - Xs;
  Xaq = Xq - Xs;
  X2dt = X2d;
  X2qt = X2q;
  Rs = Ra;
  Xsf = 1/(1/(X1d - Xs) - 1/Xad);
  Xs1d = 1/(1/(X2d - Xs) - 1/Xad - 1/Xsf);
  Xs1q = 1/(1/(X2q - Xs) - 1/Xaq);
  X1 = (X2d - Xs)/Xsf;
  X2 = (X2d - Xs)/Xs1d;
  X3 = (X2q - Xs)/Xs1q;
  //--------------------------------------------------------------------------------
  Tj = if time < TkzOn then Tj_p*Pnom/Sbaz else Tj_p*Pnom/Sbaz*Pg_new/Pg;

  Xd = if time < TkzOn then Xd_p*Sbaz/Pnom*cosfi_nom else Xd_p*Sbaz/Pnom*cosfi_nom*Pg/Pg_new;
  Xq = if time < TkzOn then Xq_p*Sbaz/Pnom*cosfi_nom else Xq_p*Sbaz/Pnom*cosfi_nom*Pg/Pg_new;
  Xs = if time < TkzOn then Xs_p*Sbaz/Pnom*cosfi_nom else Xs_p*Sbaz/Pnom*cosfi_nom*Pg/Pg_new;
  X1d = if time < TkzOn then X1d_p*Sbaz/Pnom*cosfi_nom else X1d_p*Sbaz/Pnom*cosfi_nom*Pg/Pg_new;
  X2d = if time < TkzOn then X2d_p*Sbaz/Pnom*cosfi_nom else X2d_p*Sbaz/Pnom*cosfi_nom*Pg/Pg_new;
  X2q = if time < TkzOn then X2q_p*Sbaz/Pnom*cosfi_nom else X2q_p*Sbaz/Pnom*cosfi_nom*Pg/Pg_new;

  Rf_p = (Xad+Xsf)/Wc/Td0;
  R1d_p = (Xs1d+(1/((1/Xad)+(1/Xsf))))/Wc/T2d0_p;
  R1q_p = (Xs1q+(1/((1/Xaq))))/Wc/T2q0_p;
  Rf = if time < TkzOn then Rf_p else Rf_p*Pg/Pg_new;
  R1d = if time < TkzOn then R1d_p else R1d_p*Pg/Pg_new;
  R1q = if time < TkzOn then R1q_p else R1q_p*Pg/Pg_new;
  //--------------------------------------------------------------------------------

  //Differential equations for flux linkages//
  der(Yr) = Wc*(Uf_full - Rf*ir);
  der(Yrd) = -Wc*R1d*ird;
  der(Yrq) = -Wc*R1q*irq;

  //Equations of motion//
  der(DGi) = Wc*s;
  der(s) = (Mt_pp/(1+s) - Me/(1+s) - Kd/2*s)/Tj;

  //Full excitation winding voltage//
  Uf_full = Rf*Er/Xad;

  //Electromagnetic moment//
  Me = Yad*iq - Yaq*id;

  //Excitation and damping windings currents//
  ir = (Yr - Yad)/Xsf;
  ird = (Yrd - Yad)/Xs1d;
  irq = (Yrq - Yaq)/Xs1q;

  //Stator currents//
  id = if not inService_G then 0 else if time >= TgenOff and time < TgenOff + dTgenOff then 0 else ((uq -
    E11q)*X2qt - Rs*(ud + E11d))/(X2dt*X2qt + Rs^2);
  iq = if not inService_G then 0 else if time >= TgenOff and time < TgenOff + dTgenOff then 0 else (-ud -
    E11d - Rs*id)/X2qt;

  //Ancillary EMF//
  E11d = X3*Yrq;
  E11q = X1*Yr + X2*Yrd;

  //Main flux linkages//
  Yad = E11q + id*(X2d - Xs);
  Yaq = E11d + iq*(X2q - Xs);

  //Grid variables//
  Ugen = (sqrt(ud^2 + uq^2))*Ugnom;
  Igen = (sqrt(IqG^2 + IdG^2))*Sbaz/sqrt(3)/Ugnom;
  Pgen = (uq*iq + ud*id)*Sbaz;
  Qgen = (-uq*id + ud*iq)*Sbaz;

  dUtr = sqrt(ud^2 + uq^2) - U_ref_effect;
  dWu = Wc*Ssys;
  dWf = if UqG > 0.0 or UqG < 0.0 then atan2(UdG, UqG) else atan2(UdG, 0.001);
  dIf = (ir - Ir)*Xad;

  //--------------------------------------------------------------------------------
  MT_MIN = if time < TkzOn then Mtmin*Pg_pu else Pg_new/Sbaz - 0.01;
  MT_MAX = if time < TkzOn then Mtmax*Pg_pu else Pg_new/Sbaz + 0.01;

  //-----------------------------------------------------------
  uq = UqG*cos(DeltaIJ) - UdG*sin(DeltaIJ);
  ud = UqG*sin(DeltaIJ) + UdG*cos(DeltaIJ);
  //-----------------------------------------------------------
  IqG = iq*cos(DeltaIJ) + id*sin(DeltaIJ);
  IdG = id*cos(DeltaIJ) - iq*sin(DeltaIJ);
  //-----------------------------------------------------------
  f = Wc*(1-s)/2/PI;

  //------connectors------

  //--Stator--
  Stator_pin.Vd = UdG;
  Stator_pin.Vq = UqG;

  Stator_pin.Id = IdG;
  Stator_pin.Iq = IqG;

  //---input-rotor--field--voltage---
  Er = Ef_pin.Signal;

  //----to--excitation--system---
  dUtr_pin.Signal = dUtr;
  dWu_pin.Signal = dWu;
  dWf_pin.Signal = dWf;
  dIf_pin.Signal = dIf;
  Ut_pin.Signal = Ut_pu;
  Er0_pin.Signal = Er0;
  Ugen_pin.Signal = sqrt(ud^2 + uq^2);
  dIg_pin.Signal = sqrt(IqG^2 + IdG^2) - sqrt(Id^2 + Iq^2);

  Mt_pp = max(MT_MIN, min(MT_MAX,Mt_pin.Signal))  "таким хитрым образом выбирается сигнал с регулятора, если он не ограничен Mtmax, Mtmin";
  slip_pin.Signal = if time >= TregOff then 0 else s;
  Mu0 = Mu0_pin.Signal;

  connect(dUtr_pin, dUtr_pin) annotation (Line(
      points={{78,100},{78,100}},
      color={255,255,0},
      thickness=0.5));

  annotation (
    Coordsys(
      extent=[-100, -100; 100, 100],
      grid=[2, 2],
      component=[20, 20]),
    Window(
      x=0.06,
      y=0.07,
      width=0.6,
      height=0.77),
    Diagram(coordinateSystem(
        preserveAspectRatio=false,
        preserveOrientation=false,
        extent={{-100,-100},{100,100}},
        grid={2,2},
        initialScale=0), graphics),
    Icon(
      coordinateSystem(
        preserveAspectRatio=false,
        preserveOrientation=false,
        extent={{-100,-100},{100,100}},
        grid={2,2},
        initialScale=0),
      graphics={
        Ellipse(
          extent={{-66,66},{70,-64}},
          lineColor={0,0,255},
          lineThickness=1),
        Text(extent={{-36,36},{40,-38}},  textString=
                                               "SM"),
        Text(extent={{-74,-56},{86,-98}},
          textColor={0,0,0},
          textString="%name"),
        Line(
          points={{-66,0},{-94,0}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{96,0},{70,0}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{-40,54},{-48,66},{-48,100}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{-16,64},{-16,100}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{16,64},{16,98}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{54,44},{80,66},{80,98}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{-60,30},{-80,58},{-80,92}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{-64,14},{-98,40}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{-64,-14},{-100,-42}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{-80,58},{-98,76}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{-94,-68},{-54,-34}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{-44,-64},{-44,-46}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{-96,-102},{-44,-64}},
          color={0,0,255},
          thickness=1),
        Text(
          extent={{-62,132},{-38,114}},
          textColor={0,0,0},
          textString="dIf"),
        Text(
          extent={{-142,-90},{-118,-108}},
          textColor={0,0,0},
          textString="Mu0"),
        Text(
          extent={{-140,-60},{-116,-78}},
          textColor={0,0,0},
          textString="s"),
        Text(
          extent={{-140,-28},{-116,-46}},
          textColor={0,0,0},
          textString="Mt"),
        Text(
          extent={{-140,10},{-116,-8}},
          textColor={0,0,0},
          textString="Ef"),
        Text(
          extent={{-142,50},{-118,32}},
          textColor={0,0,0},
          textString="dIg"),
        Text(
          extent={{-140,84},{-116,66}},
          textColor={0,0,0},
          textString="Er0"),
        Text(
          extent={{-94,132},{-70,114}},
          textColor={0,0,0},
          textString="Ut"),
        Text(
          extent={{-32,136},{-2,110}},
          textColor={0,0,0},
          textString="dWu"),
        Text(
          extent={{2,134},{26,112}},
          textColor={0,0,0},
          textString="dWf"),
        Line(
          points={{34,58},{48,74},{48,98}},
          color={0,0,255},
          thickness=1),
        Text(
          extent={{32,138},{62,110}},
          textColor={0,0,0},
          textString="Ugen"),
        Text(
          extent={{66,134},{90,112}},
          textColor={0,0,0},
          textString="dUtr"),
        Text(
          extent={{92,30},{162,-28}},
          textColor={0,0,0},
          textString="id
iq
ud
uq")},Ellipse(extent=[-60, 62; 60, -58], style(thickness=2)),
      Text(extent=[-38, 38; 38, -36], string="SM"),
      Text(extent=[-80, -58; 80, -100], string="%name"),
      Line(points=[-60, 2; -72, 2], style(thickness=2)),
      Line(points=[70, 2; 60, 2], style(thickness=2))),
              __Dymola_Commands(editCall=plot(
            {"L0709_1.P1","L0709_1.U1m"},
            legends={"Calibration L0709_1.P1","Calibration L0709_1.U1m"},
            colors={{255,0,0},{255,0,0}}) "Calibration_U"), Documentation(
        info="<html>
<p>Synchronous generator without exciter model. </p>
<p>Модель синхронного генератора с исключенным возбудителем. </p>
</html>"));
end SM_without_exciter;
