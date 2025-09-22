// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/widgets/texts/main_text.dart';
import 'package:portfolio/core/widgets/texts/text_enum/text_type.dart';
import 'button_enum/button_type.dart';

class MainButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final Color? loadingColor;
  final MainButtonStyle buttonStyle;
  final Widget? icon;
  final bool? isIconLeft;
  final double? width; // Optional width parameter

  const MainButton({
    super.key,
    this.icon,
    this.isIconLeft,
    required this.buttonText,
    required this.onPressed,
    this.loadingColor,
    this.isLoading = false,
    this.isDisabled = false,
    required this.buttonStyle,
    this.width, // Initialize optional width
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = buttonStyle.backgroundColor;
    return SizedBox(
      width: width ?? buttonStyle.size.width,
      height: buttonStyle.size.height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          disabledForegroundColor: backgroundColor.withOpacity(0.38),
          disabledBackgroundColor: backgroundColor.withOpacity(0.12),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: buttonStyle.borderColor),
          ),
          elevation: 0,
        ),
        onPressed: isDisabled || isLoading ? null : onPressed,
        child: isLoading
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: buttonStyle.size.height * 0.3,
                    height: buttonStyle.size.height * 0.3,
                    alignment: Alignment.center,
                    child: CircularProgressIndicator(
                      color: loadingColor,
                      strokeWidth: 2,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  MainText(
                    text: buttonText,
                    textStyleConfig: TextType.text.sm.medium,
                  )
                ],
              )
            : icon != null
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (isIconLeft == true) ...[
                        icon!,
                        SizedBox(width: 8.w),
                      ],
                      Text(
                        buttonText,
                        style: TextStyle(
                          color: buttonStyle.textColor,
                          fontSize: buttonStyle.fontSize,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (isIconLeft == false) ...[
                        SizedBox(width: 8.w),
                        icon!,
                      ],
                    ],
                  )
                : Text(
                    buttonText,
                    style: TextStyle(
                      color: buttonStyle.textColor,
                      fontSize: buttonStyle.fontSize,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
      ),
    );
  }
}
