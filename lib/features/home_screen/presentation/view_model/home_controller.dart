import 'dart:developer';

import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:portfolio/core/constants/assets.dart';
import 'package:portfolio/features/home_screen/domain/experience_card_model.dart';
import 'package:portfolio/features/home_screen/domain/project_card_model.dart';
import 'package:portfolio/features/home_screen/domain/skill_button_model.dart';
import 'package:portfolio/features/home_screen/presentation/widgets/experience_section/experience_card.dart';
import 'package:super_sliver_list/super_sliver_list.dart';
import 'dart:html' as html;

class HomeController extends GetxController {
  List<SkillButtonModel> coreSkills = SkillButtonModel.generateCoreSkills();
  List<ExperienceCardModel> experiences =
      ExperienceCardModel.generateExperienceCards();
  List<ProjectCardModel> projects = ProjectCardModel.generateProjectCards();

  final listController = ListController();
  final scrollController = ScrollController();
  bool isProjectPressed = false;
  ProjectCardModel? selectedProject;
  RxInt current = 0.obs;
  int expandedIndex = 0;
  final CarouselSliderController carouselController =
      CarouselSliderController();
final CarouselSliderController projectsCarouselController =
      CarouselSliderController();
  RxInt currentProject = 0.obs;

  @override
  void onInit() async {
    super.onInit();
  }

  void animateToItem() {
    listController.animateToItem(
      index: 3,
      scrollController: scrollController,
      alignment: 0.5,
      // You can provide duration and curve depending on the estimated
      // distance between currentPosition and the target item position.
      duration: (estimatedDistance) => Duration(milliseconds: 250),
      curve: (estimatedDistance) => Curves.easeInOut,
    );
  }

  Future<void> downloadResume() async {
    try {
      // Load the PDF from assets
      final byteData = await rootBundle.load(AppAssets.resume);
      final bytes = byteData.buffer.asUint8List();

      // Create a blob and download link
      final blob = html.Blob([bytes], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);

      // Create and trigger download
      final anchor = html.AnchorElement(href: url)
        ..target = 'blank'
        ..download = 'Mostafa-Mahfouz_mobile_developer.pdf'; // Specify filename

      html.document.body?.append(anchor);
      anchor.click();
      anchor.remove();

      // Clean up the URL
      html.Url.revokeObjectUrl(url);
    } catch (e) {
      print('Error downloading resume: $e');
      // Show error to user
    }
  }
}
