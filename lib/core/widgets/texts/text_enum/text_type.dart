import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/assets.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/constants/fonts.dart';
import 'package:portfolio/core/constants/text_style_constants.dart';

class TextType {
  static final Display display = Display();
  static final TextTypeBody text = TextTypeBody();
}

class Display {
  final SizeLevel xs = SizeLevel(TextStyleConstants.displayXs);
  final SizeLevel sm = SizeLevel(TextStyleConstants.displaySm);
  final SizeLevel md = SizeLevel(TextStyleConstants.displayMd);
  final SizeLevel lg = SizeLevel(TextStyleConstants.displayLg);
  final SizeLevel xl = SizeLevel(TextStyleConstants.displayXl);
  final SizeLevel twoXl = SizeLevel(TextStyleConstants.display2Xl);
}

class TextTypeBody {
  final SizeLevel xs = SizeLevel(TextStyleConstants.textXs);
  final SizeLevel sm = SizeLevel(TextStyleConstants.textSm);
  final SizeLevel md = SizeLevel(TextStyleConstants.textMd);
  final SizeLevel lg = SizeLevel(TextStyleConstants.textLg);
  final SizeLevel xl = SizeLevel(TextStyleConstants.textXl);
}

class SizeLevel {
  final double size;
  SizeLevel(this.size);

  TextStyleConfig get regular =>
      TextStyleConfig(size, TextStyleConstants.regular);
  TextStyleConfig get regularDecorated => TextStyleConfig(
        size,
        TextStyleConstants.regular,
        decoration: TextDecoration.lineThrough,
        decorationColor: AppColors.secondary,
        decorationThickness: 2,
      );
  TextStyleConfig get medium =>
      TextStyleConfig(size, TextStyleConstants.mediumWeight);
  TextStyleConfig get mediumUnderlined =>
      TextStyleConfig(size, TextStyleConstants.mediumWeight,
          decoration: TextDecoration.underline, decorationThickness: 1);
  TextStyleConfig get semiBold =>
      TextStyleConfig(size, TextStyleConstants.semiBold);
  TextStyleConfig get bold => TextStyleConfig(size, TextStyleConstants.bold);
}

class TextStyleConfig {
  final double size;
  final FontWeight weight;
  final TextDecoration? decoration;
  final Color? decorationColor;
  final double? decorationThickness;
  TextStyleConfig(this.size, this.weight,
      {this.decoration, this.decorationColor, this.decorationThickness});
  TextStyle get textStyle => TextStyle(
        fontSize: size,
        fontWeight: weight,
        decoration: decoration,
        decorationColor: decorationColor,
        decorationThickness: decorationThickness,
        fontFamily: AppFonts.poppins,
      );
}
