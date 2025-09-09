import 'package:flutter/material.dart';
import 'package:shopify_clone/src/theme/app_color.dart';

class AppTextStyles {
  AppTextStyles._();

  // The private default styles. We build on these.
  static const TextStyle _body = TextStyle(
    color: AppColors.textPrimary,
    fontWeight: FontWeight.w500,
    fontSize: 16,
  );

  static const TextStyle _heading = TextStyle(
    color: AppColors.textPrimary,
    fontWeight: FontWeight.bold,
    fontSize: 18,
  );

  static const TextStyle _subtitle = TextStyle(
    color: AppColors.textSecondary,
    fontWeight: FontWeight.normal,
    fontSize: 14,
  );

  static const TextStyle _textOnDark = TextStyle(
    color: AppColors.textOnDark,
    fontWeight: FontWeight.bold,
    fontSize: 16,
  );

  /// Main body text.
  static TextStyle body({double? size, FontWeight? weight, Color? color}) {
    return _body.copyWith(fontSize: size, fontWeight: weight, color: color);
  }

  /// Page heading.
  static TextStyle heading({double? size, FontWeight? weight, Color? color}) {
    return _heading.copyWith(fontSize: size, fontWeight: weight, color: color);
  }

  /// Subtitle text.
  static TextStyle subtitle({double? size, FontWeight? weight, Color? color}) {
    return _subtitle.copyWith(fontSize: size, fontWeight: weight, color: color);
  }

  /// Text on colored background.
  static TextStyle textOnDark({double? size, FontWeight? weight, Color? color}) {
    return _textOnDark.copyWith(fontSize: size, fontWeight: weight, color: color);
  }
}