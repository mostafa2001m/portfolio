import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:portfolio/core/constants/assets.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/widgets/buttons/button_enum/button_type.dart';
import 'package:portfolio/core/widgets/buttons/main_button.dart';
import 'package:portfolio/core/widgets/texts/main_text.dart';
import 'package:portfolio/core/widgets/texts/text_enum/text_type.dart';
import 'package:portfolio/features/home_screen/domain/project_card_model.dart';
import 'package:portfolio/features/home_screen/presentation/view_model/home_controller.dart';
import 'package:portfolio/features/home_screen/presentation/widgets/projects_section/images_dialog.dart';
import 'package:portfolio/features/home_screen/presentation/widgets/projects_section/project_info_screen.dart';

class ProjectCard extends StatelessWidget {
  final ProjectCardModel project;
  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (controller) {
      return SizedBox(
        child: Column(
          children: [
            Container(
                height: 150.h,
                margin: EdgeInsets.symmetric(horizontal: 8.w),
                width: double.infinity,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                    color: project.color),
                padding: EdgeInsets.symmetric(vertical: 8.w),
                child: Center(
                    child: Hero(
                  tag: 'project_icon_${project.name}',
                  child: Image.asset(
                    project.image,
                    width: 150.w,
                  ),
                ))),
            Container(
                margin: EdgeInsets.symmetric(horizontal: 8.w),
                width: double.infinity,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                    ),
                    color: AppColors.projectCardColor),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MainText(
                              text: project.name,
                              textStyleConfig: TextType.text.xl.bold,
                              textAlign: TextAlign.center,
                            ),
                            MainText(
                              text: "@ ${project.company}",
                              textStyleConfig: TextType.text.sm.regular,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MainButton(
                            buttonText: "Details",
                            onPressed: () {
                              _showProjectDialog(context);
                            },
                            buttonStyle: Secondary().medium.copyWith(
                                backgroundColor: AppColors.white200,
                                borderColor: project.color,
                                textColor: project.color)),
                        if (project.googlePlayLink.isNotEmpty ||
                            project.appStoreLink.isNotEmpty ||
                            project.images.isNotEmpty)
                          MainButton(
                              buttonText: "View project",
                              onPressed: () {
                                if (project.googlePlayLink.isEmpty &&
                                    project.appStoreLink.isEmpty) {
                                  showDialog(
                                    context: context,
                                    barrierColor: Colors.transparent,
                                    builder: (context) =>
                                        PremiumImageGalleryDialog(
                                      assetPaths: project.images,
                                      initialIndex: 0,
                                      title: project.name,
                                    ),
                                  );
                                } else {
                                  controller.isProjectPressed = true;
                                  controller.selectedProject = project;
                                  controller.update(['home_screen']);
                                }
                              },
                              buttonStyle: Primary()
                                  .medium
                                  .copyWith(backgroundColor: project.color))
                      ],
                    ),
                    // MainText(
                    //   text: project.description,
                    //   textStyleConfig: TextType.text.md.regular,
                    //   overflow: TextOverflow.visible,
                    // ),
                    // SizedBox(
                    //   height: 8.h,
                    // ),
                    // Align(
                    //   alignment: AlignmentDirectional.centerStart,
                    //   child: MainText(
                    //     text: "Features",
                    //     textStyleConfig: TextType.text.sm.bold,
                    //     textAlign: TextAlign.center,
                    //   ),
                    // ),
                    // SizedBox(
                    //   height: 4.h,
                    // ),
                    // SizedBox(
                    //   height: 20.h,
                    //   child: ListView.builder(
                    //     itemCount: project.features.length,
                    //     scrollDirection: Axis.horizontal,
                    //     itemBuilder: (context, index) {
                    //       return Container(
                    //         margin: EdgeInsets.only(right: 8.w),
                    //         padding: EdgeInsets.symmetric(
                    //           horizontal: 8.w,
                    //         ),
                    //         decoration: BoxDecoration(
                    //           borderRadius: BorderRadius.all(Radius.circular(4)),
                    //           border: Border.all(
                    //             color: AppColors.primary,
                    //           ),
                    //         ),
                    //         child: Center(
                    //           child: MainText(
                    //             text: project.features[index],
                    //             textStyleConfig: TextType.text.lg.regular,
                    //             color: AppColors.primary,
                    //             textAlign: TextAlign.center,
                    //           ),
                    //         ),
                    //       );
                    //     },
                    //   ),
                    // ),
                    SizedBox(
                      height: 8.h,
                    ),
                  ],
                )),
          ],
        ),
      );
    });
  }

  _showProjectDialog(BuildContext context) async {
    return Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black54,
        transitionDuration: Duration(milliseconds: 100),
        pageBuilder: (_, __, ___) => ProjectDialogContent(project: project),
        // transitionsBuilder: (_, animation, __, child) {
        //   // return FadeTransition(opacity: animation, child: child);
        // },
      ),
    );
  }
}
