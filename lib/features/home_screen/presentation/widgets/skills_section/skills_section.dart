import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:portfolio/core/constants/assets.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/widgets/texts/main_text.dart';
import 'package:portfolio/core/widgets/texts/text_enum/text_type.dart';
import 'package:portfolio/features/home_screen/presentation/view_model/home_controller.dart';
import 'package:portfolio/features/home_screen/presentation/widgets/skills_section/skill_container_button.dart';
import 'package:portfolio/main.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (controller) {
      return Column(
        children: [
          MainText(
            text: "Core Skills",
            textStyleConfig: TextType.text.xl.bold,
            textAlign: TextAlign.center,
          ),
          Padding(
            padding: EdgeInsets.symmetric(
                    horizontal:
                        isMobile(context) ? Get.width * 0.4 : Get.width * 0.45)
                .copyWith(bottom: 16.h),
            child: Container(
              height: 5,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ),
          AnimatedSwitcher(
            duration: Duration(milliseconds: 500),
            switchInCurve: Curves.easeIn,
            switchOutCurve: Curves.easeOut,
            layoutBuilder: (currentChild, previousChildren) => Stack(
              children: [
                ...previousChildren,
                if (currentChild != null) currentChild,
              ],
            ),
            child: isMobileSkills(context)
                ? mobileSkills(controller)
                : Container(
                    width: Get.width * 0.7,
                    height: Get.height * 0.4,
                    child: GridView.builder(
                      padding: EdgeInsets.all(16),
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 400, // Each item's max width
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 5, // Width / Height
                      ),
                      itemCount: controller.coreSkills.length,
                      itemBuilder: (context, index) {
                        return SkillContainerButton(
                            skill: controller.coreSkills[index]);
                      },
                    ),
                  ),
          )
        ],
      );
    });
  }

  mobileSkills(controller) {
    return Column(
      children: [
        ...controller.coreSkills.map((skill) {
          return SkillContainerButton(skill: skill);
        }).toList()
      ],
    );
  }
}
