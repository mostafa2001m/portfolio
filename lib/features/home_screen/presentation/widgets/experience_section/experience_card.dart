import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portfolio/core/constants/assets.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/widgets/texts/main_text.dart';
import 'package:portfolio/core/widgets/texts/text_enum/text_type.dart';
import 'package:portfolio/features/home_screen/domain/experience_card_model.dart';
import 'package:portfolio/main.dart';

class ExperienceCard extends StatelessWidget {
  final ExperienceCardModel experience;
  const ExperienceCard({super.key, required this.experience});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.primary,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.all(isMobileSkills(context) ? 16.w : 16),
      margin: EdgeInsets.symmetric(horizontal: 8.w),
      child: Column(
        children: [
          Align(
            alignment: AlignmentDirectional.topStart,
            child: MainText(
              text: experience.position,
              textStyleConfig: TextType.text.lg.bold,
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Image.asset(
                experience.image.isNotEmpty
                    ? experience.image
                    : AppAssets.companyIcon,
                width: isMobileSkills(context) ? 18.w : 32,
              ),
              SizedBox(width: isMobileSkills(context) ? 8.w : 8),
              MainText(
                text: experience.companyName,
                textStyleConfig: TextType.text.md.regular,
                textAlign: TextAlign.center,
              ),
            ],
          ),
          SizedBox(height: 8.h),
          MainText(
            text: experience.description,
            textStyleConfig: TextType.text.sm.regular,
            overflow: TextOverflow.visible,
            textAlign: TextAlign.start,
          ),
          Row(
            children: [
              Image.asset(
                AppAssets.codeIcon,
                width: isMobileSkills(context) ? 18.w : 24,
                color: AppColors.secondary,
              ),
              SizedBox(width: isMobileSkills(context) ? 8.w : 8),
              MainText(
                text: "Technologies",
                textStyleConfig: TextType.text.md.regular,
                textAlign: TextAlign.center,
              ),
            ],
          ),
          SizedBox(
            height: 4.h,
          ),
          SizedBox(
            height: 20.h,
            child: ListView.builder(
              itemCount: experience.technologies.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  margin:
                      EdgeInsets.only(right: isMobileSkills(context) ? 8.w : 8),
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                  ),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                      color: AppColors.primary),
                  child: Center(
                    child: MainText(
                      text: experience.technologies[index],
                      textStyleConfig: TextType.text.lg.regular,
                      color: AppColors.onPrimary,
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(
            height: 8.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.calendar_month_outlined,
                  size: isMobileSkills(context) ? 18.w : 24),
              SizedBox(width: isMobileSkills(context) ? 8.w : 8),
              MainText(
                text: experience.duration,
                textStyleConfig: TextType.text.md.regular,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
