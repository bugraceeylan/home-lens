import 'package:flutter/material.dart';

abstract final class AppLocales {
  static const path = 'assets/translations';

  static const tr = Locale('tr');
  static const en = Locale('en');

  static const Locale fallback = tr;

  static const List<Locale> supported = [tr, en];
}
