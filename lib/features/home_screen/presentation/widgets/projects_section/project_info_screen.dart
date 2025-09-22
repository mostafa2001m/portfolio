import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/widgets/texts/main_text.dart';
import 'package:portfolio/core/widgets/texts/text_enum/text_type.dart';
import 'package:portfolio/features/home_screen/domain/project_card_model.dart';
import 'package:portfolio/features/home_screen/domain/skill_button_model.dart';
import 'package:portfolio/main.dart';

class ProjectDialogContent extends StatelessWidget {
  final ProjectCardModel project;

  const ProjectDialogContent({required this.project});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.transparent,
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            width: MediaQuery.of(context).size.width < 700
                ? null
                : MediaQuery.of(context).size.width < 1000
                    ? Get.width * 0.7
                    : Get.width * 0.4,
            padding: EdgeInsets.all(isMobile(context)
                ? 20.w
                : MediaQuery.of(context).size.width < 1000
                    ? 8
                    : 16),
            decoration: BoxDecoration(
              color: AppColors.kSurfaceColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header with Hero
                Row(
                  children: [
                    Hero(
                      tag: 'project_icon_${project.name}',
                      child: Image.asset(
                        project.image,
                        width: 32.w,
                        height: 32.w,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: MainText(
                        text: project.name,
                        textStyleConfig: TextType.text.xl.semiBold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),

                // Description
                MainText(
                  text: project.description ?? 'No description available.',
                  textStyleConfig: TextType.text.md.regular,
                  overflow: TextOverflow.visible,
                  textAlign: TextAlign.left,
                ),
                SizedBox(height: 20.h),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 10.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: MainText(
                      text: 'Close',
                      color: AppColors.onPrimary,
                      textStyleConfig: TextType.text.sm.medium,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
