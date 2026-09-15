import 'package:flutter/material.dart';

extension AppRadiusExt on num {
  BorderRadius get radius => BorderRadius.circular(toDouble());
}
