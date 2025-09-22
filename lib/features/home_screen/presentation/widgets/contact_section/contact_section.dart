import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:portfolio/core/constants/assets.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/widgets/texts/main_text.dart';
import 'package:portfolio/core/widgets/texts/text_enum/text_type.dart';
import 'package:portfolio/features/home_screen/presentation/view_model/home_controller.dart';
import 'package:portfolio/main.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
        id: 'contactSection',
        builder: (controller) {
          return Column(
            children: [
              SizedBox(height: 20.h),
              MainText(
                text: "Get in Touch",
                textStyleConfig: TextType.display.sm.bold,
                textAlign: TextAlign.center,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                        horizontal: MediaQuery.of(context).size.width < 500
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
              MainText(
                text: "Amman, Jordan",
                textStyleConfig: TextType.text.md.regular,
                textAlign: TextAlign.center,
                isSelectable: true,
              ),
              SizedBox(height: 4.h),
              MainText(
                text: "+962 7 7894 2157",
                textStyleConfig: TextType.text.md.regular,
                textAlign: TextAlign.center,
                isSelectable: true,
              ),
              SizedBox(height: 4.h),
              MainText(
                text: "mostafamahfouz51@gmail.com",
                textStyleConfig: TextType.text.md.regular,
                textAlign: TextAlign.center,
                isSelectable: true,
              ),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 16.w,
                children: [
                  Obx(() {
                    return InkWell(
                      onTap: () async {
                        final Uri url = Uri.parse(
                            'https://www.linkedin.com/in/mostafa-mahfouz-97bb59278/');
                        if (await canLaunchUrl(url)) {
                          await launchUrl(
                            url,
                            mode: LaunchMode
                                .externalApplication, // opens in new tab on web
                          );
                        } else {
                          throw 'Could not launch $url';
                        }
                      },
                      child: Image.asset(
                        AppAssets.linkedInIcon,
                        width:
                            MediaQuery.of(context).size.width < 500 ? 30.w : 30,
                        color: AppColors.secondary,
                      ),
                    );
                  }),
                  InkWell(
                    onTap: () async {
                      final Uri url =
                          Uri.parse('https://github.com/mostafa2001m');
                      if (await canLaunchUrl(url)) {
                        await launchUrl(
                          url,
                          mode: LaunchMode
                              .externalApplication, // opens in new tab on web
                        );
                      } else {
                        throw 'Could not launch $url';
                      }
                    },
                    child: Image.asset(
                      AppAssets.githubIcon,
                      width:
                          MediaQuery.of(context).size.width < 500 ? 30.w : 30,
                      color: AppColors.secondary,
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      final Uri emailUri = Uri(
                          scheme: 'mailto',
                          path: 'mostafamahfouz51@gmail.com',
                          queryParameters: {
                            'subject': 'Hello',
                            'body': 'I would like to get in touch with you.'
                          });

                      if (await canLaunchUrl(emailUri)) {
                        await launchUrl(emailUri);
                      } else {
                        throw 'Could not launch email client';
                      }
                    },
                    child: Image.asset(
                      AppAssets.emailIcon,
                      width:
                          MediaQuery.of(context).size.width < 500 ? 30.w : 30,
                      color: AppColors.secondary,
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      final Uri telUri = Uri(
                        scheme: 'tel',
                        path: '+962778942157',
                      );

                      if (await canLaunchUrl(telUri)) {
                        await launchUrl(telUri);
                      } else {
                        throw 'Could not launch phone dialer';
                      }
                    },
                    child: Image.asset(
                      AppAssets.phoneIcon,
                      width:
                          MediaQuery.of(context).size.width < 500 ? 30.w : 30,
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              )
            ],
          );
        });
  }
}
