import 'package:home_lens/core/extensions/device_config.dart';

extension SizeExt on num {
  double w() => DeviceConfig.screenWidth! * this;
  double h() => DeviceConfig.screenHeight! * this;

  double allWidth() => DeviceConfig.screenWidth!;
  double allHeight() => DeviceConfig.screenHeight!;
}
