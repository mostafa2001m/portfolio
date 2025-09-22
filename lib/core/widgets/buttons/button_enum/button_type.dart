import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/colors.dart';

class ButtonType {
  static final Primary primary = Primary();
  static final Secondary secondary = Secondary();
  static final Link link = Link();
}

class Primary {
  final MainButtonStyle small = MainButtonStyle(
    size: const Size(107, 36),
    fontSize: 14.0,
    backgroundColor: AppColors.primary,
    textColor: AppColors.onPrimary,
    borderColor: AppColors.transparent,
  );

  final MainButtonStyle medium = MainButtonStyle(
    size: const Size(111, 40),
    fontSize: 14.0,
    backgroundColor: AppColors.primary,
    textColor: AppColors.onPrimary,
    borderColor: AppColors.transparent,
  );
  final MainButtonStyle disabledMedium = MainButtonStyle(
    size: const Size(111, 40),
    fontSize: 14.0,
    backgroundColor: AppColors.primary200,
    textColor: AppColors.onPrimary,
    borderColor: Colors.transparent,
  );

  final MainButtonStyle large = MainButtonStyle(
    size: const Size(126, 44),
    fontSize: 16.0,
    backgroundColor: AppColors.primary,
    textColor: AppColors.onPrimary,
    borderColor: AppColors.transparent,
  );

  final MainButtonStyle xlarge = MainButtonStyle(
    size: const Size(130, 48),
    fontSize: 16.0,
    backgroundColor: AppColors.primary,
    textColor: AppColors.onPrimary,
    borderColor: AppColors.transparent,
  );
}

class Secondary {
  final MainButtonStyle small = MainButtonStyle(
    size: const Size(107, 36),
    fontSize: 14.0,
    backgroundColor: AppColors.secondaryButtonBackground,
    textColor: AppColors.secondary,
    borderColor: AppColors.gray300,
  );

  final MainButtonStyle medium = MainButtonStyle(
    size: const Size(111, 40),
    fontSize: 14.0,
    backgroundColor: AppColors.onPrimary,
    textColor: AppColors.gray700,
    borderColor: AppColors.gray300,
  );

  final MainButtonStyle large = MainButtonStyle(
    size: const Size(126, 44),
    fontSize: 16.0,
    backgroundColor: AppColors.onPrimary,
    textColor: AppColors.gray700,
    borderColor: AppColors.gray300,
  );

  final MainButtonStyle xlarge = MainButtonStyle(
    size: const Size(130, 48),
    fontSize: 16.0,
    backgroundColor: AppColors.onPrimary,
    textColor: AppColors.gray700,
    borderColor: AppColors.gray300,
  );
}

class Link {
  final MainButtonStyle small = MainButtonStyle(
    size: const Size(107, 36),
    fontSize: 14.0,
    backgroundColor: AppColors.onPrimary,
    textColor: AppColors.primary700,
    borderColor: AppColors.transparent,
  );

  final MainButtonStyle medium = MainButtonStyle(
    size: const Size(111, 40),
    fontSize: 14.0,
    backgroundColor: AppColors.onPrimary,
    textColor: AppColors.primary700,
    borderColor: AppColors.transparent,
  );

  final MainButtonStyle large = MainButtonStyle(
    size: const Size(126, 44),
    fontSize: 16.0,
    backgroundColor: AppColors.onPrimary,
    textColor: AppColors.primary700,
    borderColor: AppColors.transparent,
  );

  final MainButtonStyle xlarge = MainButtonStyle(
    size: const Size(130, 48),
    fontSize: 16.0,
    backgroundColor: AppColors.onPrimary,
    textColor: AppColors.primary700,
    borderColor: AppColors.transparent,
  );
}

class MainButtonStyle {
  final Size size;
  final double fontSize;
  final Color backgroundColor;
  final Color textColor;
  final Color borderColor;

  MainButtonStyle({
    required this.size,
    required this.fontSize,
    required this.backgroundColor,
    required this.textColor,
    required this.borderColor,
  });
  MainButtonStyle copyWith({
    Size? size,
    double? fontSize,
    Color? backgroundColor,
    Color? textColor,
    Color? borderColor,
  }) {
    return MainButtonStyle(
      size: size ?? this.size,
      fontSize: fontSize ?? this.fontSize,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textColor: textColor ?? this.textColor,
      borderColor: borderColor ?? this.borderColor,
    );
  }
}
