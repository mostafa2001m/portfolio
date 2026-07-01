import 'package:portfolio/core/constants/assets.dart';

class SkillButtonModel {
  final String skillName;
  final String skillIconPath;
  final String skillDescription;

  SkillButtonModel({
    required this.skillName,
    required this.skillIconPath,
    required this.skillDescription,
  });

  static List<SkillButtonModel> generateCoreSkills() {
    return [
      SkillButtonModel(
        skillName: "Flutter",
        skillIconPath: AppAssets.flutterLogo,
        skillDescription:
            "With over 3.5 years of hands-on experience in Flutter development, I have built multiple production-grade mobile applications for both Android and iOS platforms. I specialize in crafting highly performant, beautiful, and maintainable applications using Flutter’s flexible UI toolkit. My experience includes everything from complex animations and custom widgets to plugin integration and architecture optimization.",
      ),
      SkillButtonModel(
        skillName: "State Management",
        skillIconPath: AppAssets.flutterLogo,
        skillDescription:
            "Throughout my Flutter journey, I’ve used various state management approaches like GetX, Riverpod, and Provider based on the project needs. I understand when to use simple vs reactive state patterns, and I’ve designed scalable state management structures that enhance app stability, modularity, and testability. This skill has been crucial in handling dynamic UIs, forms, authentication flows, and complex user interactions.",
      ),
      SkillButtonModel(
        skillName: "Responsive Design",
        skillIconPath: AppAssets.uiUxIcon,
        skillDescription:
            "I specialize in creating responsive and adaptive UIs that look great across different screen sizes and platforms. Using tools like MediaQuery, LayoutBuilder, and flutter_screenutil, I ensure that my apps provide a consistent experience on phones, tablets, and web. My approach to UI design emphasizes pixel-perfect layouts, accessibility, and fluid animations that feel natural and intuitive.",
      ),
      SkillButtonModel(
        skillName: "Firebase Integration",
        skillIconPath: AppAssets.firebaseIcon,
        skillDescription:
            "I have extensive experience integrating Firebase services into Flutter applications, including Firebase Authentication, Firestore, Cloud Messaging (push notifications), Firebase Storage, Analytics, and Realtime Database. I’ve used Firebase for real-time chat apps, authentication systems, cloud storage, and analytics tracking, allowing me to build feature-rich, scalable, and cloud-connected mobile experiences.",
      ),
      SkillButtonModel(
        skillName: "REST API & JSON",
        skillIconPath: AppAssets.apiIcon,
        skillDescription:
            "I’ve consumed and integrated RESTful APIs in nearly every project I’ve worked on. I follow best practices for networking in Flutter using packages like `http` and `dio`, and I implement robust error handling, caching, and retry mechanisms. I’m also proficient in serializing and deserializing complex JSON structures and organizing API layers following clean architecture principles.",
      ),
      SkillButtonModel(
        skillName: "App Deployment",
        skillIconPath: AppAssets.googlePlay,
        skillDescription:
            "I have experience with the complete deployment process for both Android and iOS apps. From code signing, generating release builds, to publishing on the Google Play Store and Apple App Store, I’ve successfully managed and automated the release cycles. Additionally, I’ve worked with CI/CD tools like GitHub Actions and Codemagic to streamline the build, test, and deploy pipelines for faster and more reliable releases.",
      ),
      SkillButtonModel(
        skillName: "Version Control",
        skillIconPath: AppAssets.versionControlIcon,
        skillDescription:
            "I rely heavily on Git for version control and project collaboration. I’m comfortable with Git branching strategies, resolving conflicts, using pull requests, and reviewing code through GitHub. I’ve worked in teams using both solo and collaborative Git workflows, and I use Git not only for code versioning but also for maintaining clean commit history and automating release tracking.",
      ),
      SkillButtonModel(
        skillName: "Springboot",
        skillIconPath: AppAssets.springbootIcon,
        skillDescription:
            "During my previous role, I began learning Spring Boot to expand my backend development skills. I successfully developed my first fully functional web service using Spring Boot, which was integrated into a mobile application for real-time data exchange. This experience taught me the foundations of RESTful service development, request/response handling, security, and connecting with databases—all of which have enhanced my understanding of backend systems and API design.",
      ),
      SkillButtonModel(
        skillName: "Azure DevOps",
        skillIconPath: AppAssets.azureDevOpsIcon,
        skillDescription:
            "I have extensive experience managing the Azure DevOps ecosystem, specifically in tailoring project management workflows and automation. I specialize in configuring custom process settings, implementing complex board styling rules, and managing project wikis to optimize team productivity. My work often involves integrating these workflows with automated systems, such as synchronizing data between Azure Boards and backend services to ensure a seamless development lifecycle.",
      ),
    ];
  }
}
