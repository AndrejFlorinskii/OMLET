within OMLET.Basic.FACTS;
model Energy_storage
  outer SysData sysData;
  //--------    -----------------------
//  parameter Real TgenOn=1000;
//  parameter Real dTgenOn=10;
//-------------- -----------------------------------
  parameter Boolean inService = true "ESS topological condition";

  parameter Real Sbaz=sysData.Sbaz "Bazic power, MVA";

  parameter Real Pn=5 "Nomunal ESS active power, MW";
  parameter Real Qn=5 "Nomunal ESS reactive power, Mvar";

  parameter Real Pn_max=10 "Nomunal ESS active power, MW";
  parameter Real Qn_max=10 "Nomunal ESS reactive power, Mvar";

  parameter Real TAstart=1000 "1-st start of ESS P work";
  parameter Real TAstop=1005 "1-st stop of ESS P work";

  parameter Real TAstart2=1010 "2-nd start of ESS P work";
  parameter Real TAstop2=1020 "2-nd stop of ESS P work";

  parameter Real TRstart=1000 "1-st start of ESS Q work";
  parameter Real TRstop=1005 "1-st stop of ESS Q work";

  parameter Real TRstart2=1010 "2-nd start of ESS Q work";
  parameter Real TRstop2=1020 "2-nd stop of ESS Q work";

  parameter Real Mode=1 "Mode of work, 1 or 2";

  parameter Real Gn(fixed=false);
  parameter Real Gn_max(fixed=false);
  parameter Real Bn(fixed=false);
  parameter Real Bn_max(fixed=false);

//----------  -------------------------------
  Real Udn, Uqn, Iqn, Idn;
  Real Pn_fact, Qn_fact, Gnn, Bnn, Idn1, Iqn1, Idn2, Iqn2;


  Interfaces.Pin_v2 inp
    annotation (Placement(transformation(extent={{-10,90},{10,110}})));

initial equation
  // calculating conductivity from power
  Gn = if not inService then 0.00001 else
  Pn/Sbaz;
  Bn = if not inService then -0.00001 else
  -Qn/Sbaz;

  Gn_max = if not inService then 0.00001 else
  Pn_max/Sbaz;
  Bn_max = if not inService then -0.00001 else
  -Qn_max/Sbaz;

equation

//-----------------  ------------------------
  Pn_fact =  (Uqn*Iqn + Udn*Idn)*Sbaz;
  Qn_fact = (-Uqn*Idn + Udn*Iqn)*Sbaz;

  Gnn  = if time>=TAstart  and time<=TAstop  then (Gn_max-Gn)*(1-exp(-(time-TAstart)/((TAstop-TAstart)/5)))
    else if time>=TAstart2 and time<=TAstop2 then (Gn_max-Gn)*(exp(-(time-TAstart2)/((TAstop2-TAstart2)/5)))
    else if time>TAstop    and time<TAstart2 then Gn_max
                                           else Gn;

  Bnn  = if time>=TRstart  and time<=TRstop  then (Bn_max-Bn)*(1-exp(-(time-TRstart)/((TRstop-TRstart)/5)))
    else if time>=TRstart2 and time<=TRstop2 then (Bn_max-Bn)*(exp(-(time-TRstart2)/((TRstop2-TRstart2)/5)))
    else if time>TRstop    and time<TRstart2 then Bn_max
                                           else Bn;

  //-----------     ---------------------
  //  Idn = if Mode = 1 then Udn*Gnn + Uqn*Bnn
  //   else if Mode = 2 and Uqn <> 0 then Udn*Gnn/(Udn^2+Uqn^2) + Uqn*Bnn/(Udn^2+Uqn^2)
  //   else Udn*Gn/(Udn^2+0.000001) + 0.001*Bnn/(Udn^2+0.000001);

  //  Iqn = if Mode = 1 then Uqn*Gnn - Udn*Bnn
  //   else if Mode = 2 and Uqn <> 0 then Uqn*Gnn/(Udn^2+Uqn^2) - Udn*Bnn/(Udn^2+Uqn^2)
  //   else 0.001*Gnn/(Udn^2+0.000001) - Udn*Bnn/(Udn^2+0.000001);

  Idn1 = Udn*Gnn - Uqn*Bnn;
  Iqn1 = Uqn*Gnn + Udn*Bnn;

  Idn2 = if Uqn > 0 or Uqn < 0 then Udn*Gnn/(Udn^2+Uqn^2) - Uqn*Bnn/(Udn^2+Uqn^2) else Udn*Gnn/(Udn^2+0.000001) - 0.001*Bnn/(Udn^2+0.000001);
  Iqn2 = if Uqn > 0 or Uqn < 0 then Uqn*Gnn/(Udn^2+Uqn^2) + Udn*Bnn/(Udn^2+Uqn^2) else 0.001*Gnn/(Udn^2+0.000001) + Udn*Bnn/(Udn^2+0.000001);

  Idn = if Mode > 1 or Mode < 1 then Idn2 else Idn1;
  Iqn = if Mode > 1 or Mode < 1 then Iqn2 else Iqn1;

  // Connectors
  inp.Vd = Udn;
  inp.Vq = Uqn;

  inp.Id = Idn;
  inp.Iq = Iqn;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-60,40},{60,-80}},
          lineColor={28,108,200},
          lineThickness=0.5),
        Rectangle(
          extent={{-60,60},{60,40}},
          lineColor={28,108,200},
          lineThickness=0.5),
        Line(
          points={{0,60},{0,92}},
          color={28,108,200},
          thickness=0.5),
        Polygon(
          points={{4,32},{-20,-14},{0,-14},{-8,-52},{20,-4},{0,-4},{4,32}},
          lineColor={255,255,0},
          lineThickness=0.5,
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid),
          Text(
          textString=DynamicSelect("Pn MW", String(Pn_fact, significantDigits=3) + " MW"),
          visible=displayPowerFlow,
          extent={{-94,-116},{104,-154}},
          textColor={0,168,6}),
        Text(
          textString=DynamicSelect("Qn MVar", String(Qn_fact, significantDigits=3) + " MVar"),
          visible=displayPowerFlow,
          extent={{-94,-146},{104,-184}},
          textColor={102,44,145}),
        Text(extent={{-98,-82},{102,-118}},
          textColor={0,0,0},
          textString="%name")}),                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end Energy_storage;
