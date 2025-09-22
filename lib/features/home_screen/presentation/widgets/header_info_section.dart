import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:portfolio/core/constants/assets.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/constants/fonts.dart';
import 'package:portfolio/core/theme/theme_controller.dart';
import 'package:portfolio/core/widgets/buttons/button_enum/button_type.dart';
import 'package:portfolio/core/widgets/buttons/main_button.dart';
import 'package:portfolio/core/widgets/texts/main_text.dart';
import 'package:portfolio/core/widgets/texts/text_enum/text_type.dart';
import 'package:portfolio/features/home_screen/presentation/view_model/home_controller.dart';
import 'package:portfolio/features/home_screen/presentation/widgets/resume_screen/resume_screen.dart';
import 'package:portfolio/main.dart';

class HeaderInfoSection extends StatelessWidget {
  const HeaderInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (controller) {
      final bool mobile = isMobile(context);
      return AnimatedSwitcher(
        duration: Duration(milliseconds: 500),
        switchInCurve: Curves.easeIn,
        switchOutCurve: Curves.easeOut,
        layoutBuilder: (currentChild, previousChildren) => Stack(
          children: [
            ...previousChildren,
            if (currentChild != null) currentChild,
          ],
        ),
        child: mobile
            ? mobileHeaderWidget(controller)
            : desktopHeaderWidget(controller),
      );
    });
  }

  Padding desktopHeaderWidget(HomeController controller) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w).copyWith(top: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: Get.width * 0.3,
        children: [
          developerImage(),
          Column(
            spacing: 10,
            children: [
              MainText(
                  text: "Mostafa Mahfouz",
                  textStyleConfig: TextType.display.sm.bold),
              ShaderMask(
                shaderCallback: (bounds) {
                  return const LinearGradient(
                    colors: [
                      AppColors.primary,
                      AppColors.primary600,
                      AppColors.primary100,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(
                      Rect.fromLTWH(0, 0, bounds.width, bounds.height));
                },
                blendMode: BlendMode.srcIn,
                child: DefaultTextStyle(
                  style: const TextStyle(
                    fontSize: 20,
                    fontFamily: AppFonts.poppins,
                    fontWeight: FontWeight.bold,
                  ),
                  child: AnimatedTextKit(
                    repeatForever: false,
                    totalRepeatCount: 1, // Typing once
                    animatedTexts: [
                      TypewriterAnimatedText(
                        'Mobile Developer',
                        speed: const Duration(
                            milliseconds:
                                100), // Optional: control typing speed
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                spacing: 16,
                children: [
                  MainButton(
                      buttonText: "View Projects",
                      onPressed: () {
                        controller.animateToItem();
                      },
                      icon: Icon(
                        Icons.arrow_circle_right_outlined,
                        color: AppColors.onPrimary,
                      ),
                      isIconLeft: false,
                      width: 170,
                      buttonStyle: Get.find<ThemeController>().isDarkMode.value
                          ? Secondary().small
                          : Primary().small),
                  MainButton(
                      buttonText: "View Resume",
                      onPressed: () {
                        Get.to(ResumeViewer());
                      },
                      icon: Icon(
                        Icons.arrow_circle_right_outlined,
                        color: AppColors.secondary,
                      ),
                      width: 170,
                      isIconLeft: false,
                      buttonStyle: Get.find<ThemeController>().isDarkMode.value
                          ? Primary().small
                          : Secondary().small)
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  Column mobileHeaderWidget(HomeController controller) {
    return Column(
      children: [
        SizedBox(height: 30.h),
        developerImage(),
        SizedBox(height: 20.h),
        Center(
          child: MainText(
              text: "Mostafa Mahfouz",
              textStyleConfig: TextType.display.sm.bold),
        ),
        SizedBox(height: 10.h),
        Center(
            child: ShaderMask(
          shaderCallback: (bounds) {
            return const LinearGradient(
              colors: [
                AppColors.primary,
                AppColors.primary600,
                AppColors.primary100,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height));
          },
          blendMode: BlendMode.srcIn,
          child: DefaultTextStyle(
            style: const TextStyle(
              fontSize: 20,
              fontFamily: AppFonts.poppins,
              fontWeight: FontWeight.bold,
            ),
            child: AnimatedTextKit(
              repeatForever: false,
              totalRepeatCount: 1, // Typing once
              animatedTexts: [
                TypewriterAnimatedText(
                  'Mobile Developer',
                  speed: const Duration(
                      milliseconds: 100), // Optional: control typing speed
                ),
              ],
            ),
          ),
        )),
        SizedBox(height: 20.h),
        Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: Obx(() {
            return MainButton(
                buttonText: "View Projects",
                onPressed: () {
                  controller.animateToItem();
                },
                icon: Icon(
                  Icons.arrow_circle_right_outlined,
                  color: AppColors.onPrimary,
                ),
                isIconLeft: false,
                width: 140.w,
                buttonStyle: Get.find<ThemeController>().isDarkMode.value
                    ? Secondary().small
                    : Primary().small);
          }),
        ),
        Obx(() {
          return MainButton(
              buttonText: "View Resume",
              onPressed: () {
                Get.to(ResumeViewer());
              },
              icon: Icon(
                Icons.arrow_circle_right_outlined,
                color: AppColors.secondary,
              ),
              width: 140.w,
              isIconLeft: false,
              buttonStyle: Get.find<ThemeController>().isDarkMode.value
                  ? Primary().small
                  : Secondary().small);
        }),
        SizedBox(height: 20.h),
      ],
    );
  }

  Stack developerImage() {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Shadow layer
        Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            // Blur using a shadow color
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.3),
                blurRadius: 30,
                spreadRadius: 1,
                offset: const Offset(0, 15),
              ),
            ],
          ),
        ),

        Container(
          width: 180,
          height: 180,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: ClipOval(
            child: Image.asset(
              AppAssets.mostafa,
              fit: BoxFit
                  .cover, // or use BoxFit.contain/scaleDown depending on the image
              width: 180,
              height: 180,
            ),
          ),
        )
      ],
    );
  }
}
