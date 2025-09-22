import 'package:another_flutter_splash_screen/another_flutter_splash_screen.dart';
import 'package:flame_splash_screen/flame_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:portfolio/core/constants/assets.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/theme/theme_controller.dart';
import 'package:portfolio/features/home_screen/presentation/home_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:portfolio/firebase_options.dart';

bool isMobile(BuildContext context) => MediaQuery.of(context).size.width < 1000;
bool isMobileSkills(BuildContext context) => MediaQuery.of(context).size.width < 800;

void main() async {
  final themeController = Get.put(ThemeController());
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return Obx(
          () {
            // Listening to theme changes using Obx
            final themeController = Get.find<ThemeController>();

            return GetMaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'Mostafa Mahfouz',
                theme: themeController.theme.copyWith(
                  scaffoldBackgroundColor: themeController.isDarkMode.value
                      ? const Color(0xFF17171F) // Dark mode background
                      : AppColors.kSurfaceColor, // Light mode background
                ),
                home: FlutterSplashScreen(
                  useImmersiveMode: true,
                  duration: const Duration(milliseconds: 2000),
                  backgroundColor: Colors.white,
                  nextScreen: HomeScreen(),
                  splashScreenBody: Center(
                    child: Lottie.asset(
                      AppAssets.mostafaImage,
                      repeat: true,
                      width: 200, // add width and height directly here
                      height: 300,
                      fit: BoxFit.contain,
                    ),
                  ),
                ));
          },
        );
      },
    );
  }
}
