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
import 'package:portfolio/features/home_screen/presentation/widgets/contact_section/contact_section.dart';
import 'package:portfolio/features/home_screen/presentation/widgets/experience_section/experience_section.dart';
import 'package:portfolio/features/home_screen/presentation/widgets/header_info_section.dart';
import 'package:portfolio/features/home_screen/presentation/widgets/projects_section/projects_section.dart';
import 'package:portfolio/features/home_screen/presentation/widgets/skills_section/skills_section.dart';
import 'package:portfolio/features/test.dart';
import 'package:portfolio/main.dart';
import 'package:super_sliver_list/super_sliver_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
        init: HomeController(),
        id: 'home_screen',
        builder: (controller) {
          return Scaffold(
            body: Stack(
              children: [
                CustomScrollView(
                    controller: controller.scrollController,
                    slivers: [
                      SliverAppBar(
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MainText(
                                text: "MM",
                                textStyleConfig: TextType.text.xl.bold),
                            InkWell(
                              onTap: () {
                                Get.find<ThemeController>().toggleTheme();
                              },
                              child: Obx(() {
                                return Icon(
                                  Get.find<ThemeController>().isDarkMode.value
                                      ? Icons.light_mode_outlined
                                      : Icons.dark_mode_outlined,
                                  color: AppColors.secondary,
                                );
                              }),
                            )
                          ],
                        ),
                        floating: true,
                        snap: true,
                        elevation: 0,
                        backgroundColor: AppColors.kSurfaceColor,
                      ),
                      SliverPadding(
                        padding: const EdgeInsets.all(0),
                        sliver: SuperSliverList(
                          listController: controller.listController,
                          // controller: controller.scrollController,
                          delegate: SliverChildListDelegate(
                            <Widget>[
                              HeaderInfoSection(),
                              SkillsSection(),
                              ExperienceSection(),
                              ProjectsSection(),
                              ContactSection(),
                              SizedBox(height: 50.h),
                            ],
                          ),
                        ),
                      ),
                    ]),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  switchInCurve: Curves.easeOut,
                  switchOutCurve: Curves.easeIn,
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                    final inFromBottom = Tween<Offset>(
                      begin: const Offset(0, 1),
                      end: Offset.zero,
                    ).animate(animation);

                    return SlideTransition(
                      position: inFromBottom,
                      child: child,
                    );
                  },
                  child: controller.isProjectPressed
                      ? FloatingCirclesScreen(
                          key: ValueKey('project'),
                          project: controller.selectedProject,
                        )
                      : const SizedBox.shrink(key: ValueKey('empty')),
                )
              ],
            ),
          );
        });
  }
}
