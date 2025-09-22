import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/widgets/texts/text_enum/text_type.dart';

class MainText extends StatelessWidget {
  final String text;
  final TextStyleConfig textStyleConfig;
  final Color? color; // Color is optional
  final int? maxLines; // maxLines is optional
  final TextOverflow? overflow; // overflow is optional
  final TextAlign? textAlign;
  final bool isSelectable; // New boolean for selectable functionality

  const MainText({
    required this.text,
    required this.textStyleConfig,
    this.color, // Optional color
    this.maxLines, // Optional maxLines
    this.overflow, // Optional overflow
    this.textAlign,
    this.isSelectable = false, // Default to false
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      fontSize: textStyleConfig.size,
      fontWeight: textStyleConfig.weight,
      decoration: textStyleConfig.decoration,
      decorationColor: color ?? textStyleConfig.decorationColor,
      decorationThickness: textStyleConfig.decorationThickness,
      color: color ?? AppColors.secondary, // Default color if not provided
    );

    if (isSelectable) {
      return SelectionArea(
          child: Theme(
        data: Theme.of(context).copyWith(
          textSelectionTheme: TextSelectionThemeData(
            selectionColor: AppColors.primary.withOpacity(0.2),
          ),
        ),
        child: SelectableText(
          text,
          style: textStyle,
          maxLines: maxLines, // Optional maxLines
          textAlign: textAlign ?? TextAlign.start,
        ),
      ));
    }

    return Text(
      text,
      style: textStyle,
      maxLines: maxLines, // Optional maxLines
      overflow: overflow ??
          TextOverflow.ellipsis, // Default overflow behavior if not provided
      textAlign: textAlign ?? TextAlign.start,
    );
  }
}
