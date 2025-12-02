import 'package:flutter/material.dart';

extension TextThemeExtension on BuildContext {
  TextTheme get getTextTheme {
    return Theme.of(this).textTheme;
  }
}
