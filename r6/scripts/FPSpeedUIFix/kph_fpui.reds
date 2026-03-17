@replaceMethod(speedometerLogicController)
public final func OnSpeedValueChanged(speed: Float) -> Void {
    let velocity: Float = AbsF(speed);
    let multiplier: Float = GameInstance.GetStatsDataSystem(this.m_vehicle.GetGame()).GetValueFromCurve(n"vehicle_ui", velocity, n"speed_to_multiplier");
    let speedValue: Float = velocity * multiplier;
    let kmOn: Bool = Equals(MeasurementUtils.GetPlayerSettingSystem(), EMeasurementSystem.Metric);
    let displayValue: Int32;

    if kmOn {
      displayValue = RoundMath(speedValue * 1.61);
    } else {
      displayValue = RoundMath(speedValue);
    };

    if displayValue != this.m_currentSpeed {
      inkTextRef.SetText(this.m_speedTextWidget, IntToString(displayValue));
      this.m_currentSpeed = displayValue;
    };
  }
