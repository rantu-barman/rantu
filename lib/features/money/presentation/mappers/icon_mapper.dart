import 'package:flutter/material.dart';

IconData moneyFeatureIconFromKey(String key) {
  switch (key) {
    case 'single_tap':
      return Icons.touch_app_rounded;
    case 'zero_failures':
      return Icons.wifi_tethering_rounded;
    case 'refunds':
      return Icons.mobile_friendly_rounded;
    default:
      return Icons.star_rounded;
  }
}
