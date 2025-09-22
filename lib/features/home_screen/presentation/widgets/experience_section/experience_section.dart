import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:overlapped_carousel/overlapped_carousel.dart';
import 'package:portfolio/core/constants/assets.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/widgets/texts/main_text.dart';
import 'package:portfolio/core/widgets/texts/text_enum/text_type.dart';
import 'package:portfolio/features/home_screen/presentation/view_model/home_controller.dart';
import 'package:portfolio/features/home_screen/presentation/widgets/experience_section/experience_card.dart';
import 'package:portfolio/main.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
        id: 'experience_section',
        builder: (controller) {
          return Column(
            children: [
              SizedBox(height: 20.h),
              MainText(
                text: "Experiences",
                textStyleConfig: TextType.text.xl.bold,
                textAlign: TextAlign.center,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                        horizontal: isMobile(context)
                            ? Get.width * 0.4
                            : Get.width * 0.45)
                    .copyWith(bottom: 16.h),
                child: Container(
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
              SizedBox(
                width:
                    isMobileSkills(context) ? double.infinity : Get.width * 0.7,
                child: Stack(
                  children: [
                    CarouselSlider(
                      carouselController: controller.carouselController,
                      options: CarouselOptions(
                        scrollPhysics: isMobileSkills(context)
                            ? null
                            : NeverScrollableScrollPhysics(),
                        onPageChanged: (index, reason) {
                          controller.current.value = index; // if using GetX
                        },
                        height: isMobileSkills(context)
                            ? Get.width * 1.6
                            : Get.height * 0.65,
                        viewportFraction: isMobileSkills(context) ? 0.85 : 0.6,
                      ),
                      items:
                          controller.experiences.asMap().entries.map((entry) {
                        int index = entry.key;
                        final experience = entry.value;

                        // Apply lower opacity to non-active cards
                        return Obx(() {
                          final isActive = controller.current.value == index;
                          return AnimatedOpacity(
                            duration: Duration(milliseconds: 300),
                            opacity: isActive ? 1.0 : 0.4, // dim side cards
                            child: ExperienceCard(experience: experience),
                          );
                        });
                      }).toList(),
                    ),

                    // Left overlay with button
                    if (!isMobileSkills(context))
                      Positioned(
                        left: 0,
                        top: 0,
                        bottom: 0,
                        child: InkWell(
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          // overlayColor: Colors.transparent,
                          child: Icon(Icons.arrow_back_ios,
                              color: AppColors.secondary),
                          onTap: () {
                            controller.carouselController.previousPage();
                          },
                        ),
                      ),

                    // Right overlay with button
                    if (!isMobileSkills(context))
                      Positioned(
                        right: 0,
                        top: 0,
                        bottom: 0,
                        child: InkWell(
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          child: Icon(Icons.arrow_forward_ios,
                              color: AppColors.secondary),
                          onTap: () {
                            controller.carouselController.nextPage();
                          },
                        ),
                      ),
                  ],
                ),
              )
            ],
          );
        });
  }
}
