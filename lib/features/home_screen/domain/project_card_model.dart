import 'package:flutter/material.dart';
import 'package:portfolio/core/constants/assets.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/constants/strings.dart';

class ProjectCardModel {
  final String name;
  final String description;
  final String company;
  final String image;
  final List<String> features;
  final Color color;
  final String googlePlayLink;
  final String appStoreLink;
  final List<String> images;

  ProjectCardModel(
      {required this.name,
      required this.description,
      required this.images,
      required this.googlePlayLink,
      required this.appStoreLink,
      required this.company,
      required this.color,
      required this.image,
      required this.features});

  static List<ProjectCardModel> generateProjectCards() {
    return [
      ProjectCardModel(
        name: "Naqi ESS",
        company: 'Index',
        description:
            "I developed and managed the Naqi ESS application, a specialized employee self-service platform designed to streamline internal HR operations and administrative tasks[cite: 1]. I focused on the end-to-end mobile development process, including secure certificate signing and configuration for iOS and Android deployment[cite: 1].",
        image: AppAssets.naqiEssIcon,
        color: AppColors.naqiColor,
        features: [
          "Employee profile management",
          "Digital workflow automation",
          "Secure certificate-based authentication",
          "Automated leave and request tracking",
          "Real-time company announcements",
          "Cross-platform iOS and Android support",
        ],
        googlePlayLink:
            'https://play.google.com/store/apps/details?id=com.naqiess.app&pcampaignid=web_share',
        appStoreLink: 'https://apps.apple.com/us/app/naqi-ess/id6760727718',
        images: [],
      ),
      ProjectCardModel(
        name: "QTB",
        company: 'Freelance',
        description:
            "I designed and developed QTB, a comprehensive Quran studying platform tailored for high-performance educational sessions. The app facilitates seamless learning through integrated voice and video communication, specifically optimized to handle high-concurrency group sessions while maintaining stability under challenging device conditions like low battery or poor network connectivity.",
        image: AppAssets.qtbIcon,
        color: Color(0xFF9D4EDD), // Using the hex color you requested
        features: [
          "Interactive voice and video lessons",
          "Large-scale group video sessions",
          "Adaptive streaming for low network quality",
          "Battery-optimized performance modes",
          "Real-time educational communication tools",
          "Freelance end-to-end development",
        ],
        googlePlayLink: '',
        appStoreLink: '',
        images: [],
      ),
      ProjectCardModel(
        name: "Tick.It",
        company: 'Material Insights',
        description:
            "At Material Insights, I developed Tick.It—a flexible time tracking system that allows employees to clock in/out, log breaks, and request leave. I handled both the Flutter frontend and Spring Boot backend, building a scalable system that adapts to various company policies.",
        image: AppAssets.tickItIcon,
        color: AppColors.matInsightColor,
        features: [
          "Clocking in and out",
          "Editing time entries",
          "Submitting time off requests",
          "Push notifications",
          "Dynamic working hours by policy",
          "Automatic leave balance calculations",
        ],
        googlePlayLink:
            'https://play.google.com/store/apps/details?id=mat.insights.tickit&pcampaignid=web_share',
        appStoreLink:
            'https://apps.apple.com/jo/app/tick-it-time-entry-by-mi/id6745263437',
        images: [],
      ),
      ProjectCardModel(
          name: "NCLE ESS",
          company: 'Index',
          description:
              "At Index, I helped build NCLE ESS—an employee self-service application designed to streamline internal HR processes. The app allows employees to submit various service requests, such as leaves, salary slips, and document approvals, directly to their managers. It offers a centralized system that manages all employee-related operations from A to Z, making internal communication and workflows more efficient.",
          image: AppAssets.ncleEssIcon, // Replace with your asset
          color: AppColors.necleEssColor, // Replace with your brand color
          features: [
            "Employee self-service portal",
            "Leave and document request workflows",
            "Manager approval system",
            "Employee profile and records management",
            "Push notifications for request updates",
            "End-to-end HR service automation",
          ],
          appStoreLink: '',
          googlePlayLink:
              'https://play.google.com/store/apps/details?id=com.ncleess.app&pcampaignid=web_share',
          images: []),
      ProjectCardModel(
          name: "ALPS",
          company: 'Alps (UK)',
          description:
              "As a freelance developer, I built a complete lesson management system for ALPS. The app enables instructors and students to schedule lessons, track progress, and view skill evaluations. I also solved a critical issue to stabilize the system.",
          image: AppAssets.alpsAppIcon,
          color: AppColors.primary,
          features: [
            "Student & instructor dashboards",
            "Lesson scheduling and tracking",
            "In-app payment integration",
            "Skill evaluation per lesson",
            "Student progress tracking",
            "App stabilization and bug fixing",
          ],
          googlePlayLink:
              'https://play.google.com/store/apps/details?id=com.training.alps&pcampaignid=web_share',
          appStoreLink:
              'https://apps.apple.com/jo/app/alps-driving-school/id6467641870',
          images: []),
      ProjectCardModel(
          name: "Zwapit",
          company: 'RFI Business LTD (UK)',
          description:
              "Zwapit solves the problem of trading driving test dates by applying a dating app concept. Users match based on available test dates, pay a fee to unlock contact info, and arrange a swap in person—turning a real-world issue into a business.",
          image: AppAssets.zwapitIcon,
          color: AppColors.zwapitColor,
          features: [
            "Matchmaking for driving test swaps",
            "Secure in-app payments",
            "User profile management",
            "Real-time match notifications",
            "Unlock contact after payment",
            "Match history and tracking",
          ],
          googlePlayLink:
              'https://play.google.com/store/apps/details?id=com.rfi.testsapp&pcampaignid=web_share',
          appStoreLink: 'https://apps.apple.com/jo/app/zwapit/id6746044842',
          images: []),
      ProjectCardModel(
          name: "Falcons Cloud POS",
          company: 'Falcons Soft',
          description:
              "I led the development of Falcons Cloud POS—a cross-platform restaurant point-of-sale system built with Flutter. The app features real-time sync, integrations with payment providers, and order handling from platforms like Talabat and Careem.",
          image: AppAssets.falconsCloudIcon,
          color: AppColors.falconsColor,
          features: [
            "Multi-platform support (mobile/tablet/desktop)",
            "Real-time cloud synchronization",
            "MEPS payment integration",
            "Talabat & Careem orders integration",
            "Network payment handling",
            "Inventory and order dashboard",
          ],
          googlePlayLink: '',
          appStoreLink: '',
          images: [
            AppAssets.falcons1,
            AppAssets.falcons2,
            AppAssets.falcons3,
            AppAssets.falcons4,
            AppAssets.falcons5,
            AppAssets.falcons6,
            AppAssets.falcons7,
            AppAssets.falcons8,
            AppAssets.falcons10,
            AppAssets.falcons11,
            AppAssets.falcons12,
          ]),
      ProjectCardModel(
          name: "Falcons Fast Food",
          company: 'Falcons Soft',
          description: '''
          I developed the Falcons Fast Food system—an end-to-end, multi-app solution for food delivery and restaurant management. The system includes three integrated Flutter apps:

Customer App for browsing menus, placing orders, live-tracking deliveries via Google Maps, and making payments through integrated providers.
Driver App for order pickup and delivery management with real-time location updates.
Admin Dashboard to manage orders, menus, drivers, and customers with full control over operations.
The system ensures real-time synchronization and seamless coordination across all apps, providing an efficient and user-friendly experience.
          ''',
          image: AppAssets.falconFastFoodIcon,
          color: AppColors.falconsColor,
          features: [
            "Three integrated apps (Customer, Driver, Admin)",
            "Real-time Google Maps integration for live tracking",
            "Online payments",
            "Push notifications for order status updates",
            "Role-based access and authentication",
            "Dynamic menu and order management",
            "Driver assignment and delivery tracking system",
            "Customer order history and reordering",
            "Admin control panel for full system management",
            "Multi-language support (e.g., English & Arabic)",
          ],
          googlePlayLink: '',
          appStoreLink:
              'https://apps.apple.com/jo/app/chicken-king-jo/id6554001299',
          images: []),
      ProjectCardModel(
          name: "Van Sale",
          company: 'Falcons Soft',
          description:
              "Van Sale was my first major challenge at Falcons Soft. I completely rebuilt the app from scratch to support wholesale operations with modern features. The new version empowered businesses to track salesmen live, manage customer routes through Google Maps, and access detailed reports—all in real time. This upgrade turned a trusted legacy tool into a powerful business asset.",
          image: AppAssets.adminVanSaleIcon,
          color: AppColors.falconsColor,
          features: [
            "Google Maps integration",
            "Live salesmen location tracking",
            "Real-time sales monitoring",
            "Detailed sales reports",
            "Push notifications",
            "Route optimization for delivery",
          ],
          googlePlayLink: '',
          appStoreLink: '',
          images: [
            AppAssets.vanSale,
            AppAssets.vanSale2,
            AppAssets.vanSale3,
            AppAssets.vanSale4,
            AppAssets.vanSale5,
            AppAssets.vanSale6,
          ]),
      ProjectCardModel(
          name: "E-Survey",
          company: 'Adjustech',
          description:
              "E-Survey was my first complete solution, replacing manual insurance surveys with a dynamic app. The system lets the company define/edit survey questions and generates encrypted, editable PDFs once submitted by the surveyor.",
          image: AppAssets.eSurveyIcon,
          color: AppColors.zwapitColor,
          features: [
            "Dynamic admin-controlled surveys",
            "Custom question form builder",
            "Offline survey functionality",
            "Encrypted PDF generation",
            "Editable submitted surveys",
            "Real-time sync on connection",
          ],
          googlePlayLink: '',
          appStoreLink: '',
          images: [
            AppAssets.eSurvey,
            AppAssets.eSurvey1,
            AppAssets.eSurvey2,
            AppAssets.eSurvey3,
            AppAssets.eSurvey4,
          ]),
    ];
  }

//   static List<ProjectCardModel> generateProjectCards() {
//     return [
//       ProjectCardModel(
//         name: "Tick.It",
//         company: 'Material Insights',
//         description:
//             "At Material Insights, I developed Tick.It, a flexible and dynamic time tracking application tailored to meet the needs of various companies. The app enabled employees to clock in and out, log breaks, and submit time off requests—including vacations, sick leaves, and personal days. I was responsible for developing both the Flutter-based mobile app and the Spring Boot backend, ensuring a smooth, scalable, and user-friendly experience. The system also included features like automatic working hour calculations, leave balance tracking, and support for dynamic work schedules based on company policies.",
//         image: AppAssets.tickItIcon,
//         color: AppColors.matInsightColor,
//         features: [
//           "Clocking in and out",
//           "Editing time entries",
//           "Submitting time off requests (leaves, days off, sick leave)",
//           "Push notifications",
//           "Dynamic working hours based on company policies",
//           "Automatic calculation of working hours and their impact on leave balance",
//         ],
//       ),
//       ProjectCardModel(
//         name: "Falcons Cloud POS",
//         company: 'Falcons Soft',
//         description:
//             "At Falcons Soft, I led the development of **Falcons Cloud Point of Sale**, my first major commercial project. Built entirely from scratch using Flutter, this cloud-based system was designed for cross-platform use with real-time data synchronization. It provided restaurants with a scalable and dynamic POS solution, complete with integrated payment systems and third-party service support.",
//         image: AppAssets.falconsCloudIcon,
//         color: AppColors.falconsColor,
//         features: [
//           "Multi-platform support (mobile, tablet, desktop)",
//           "Real-time cloud synchronization",
//           "MEPS payment integration",
//           "Network payment integration",
//           "Talabat & Careem orders integration",
//           "Dynamic configuration for any restaurant setup",
//         ],
//       ),
//       ProjectCardModel(
//         name: "ALPS",
//         company: 'Alps (Uk)',
//         description:
//             "As a freelance developer, I built a complete system for **ALPS**, designed to help students and instructors manage lessons and payments efficiently. The app allowed students to track their progress after each lesson by viewing personalized skill evaluations, helping them identify areas for improvement. In addition to developing the full system, I also assisted in resolving a critical issue the client faced, ensuring a stable and reliable experience for all users.",
//         image: AppAssets.alpsAppIcon,
//         color: AppColors.primary,
//         features: [
//           "Student and instructor dashboards",
//           "Lesson scheduling and tracking",
//           "In-app payment integration",
//           "Skill evaluation after each lesson",
//           "Progress tracking for students",
//           "Issue resolution and app stabilization",
//         ],
//       ),

//       ProjectCardModel(
//         name: "Zwapit",
//         company: 'RFI Buisiness LTD (UK)',
//         description: '''
// RFI Business approached me with a real-world issue faced by students in the UK: the challenge of trading driving test dates with one another. I proposed a unique solution—applying a dating app concept where users could match based on compatible test dates.

// Once matched, users would pay a small fee to unlock each other’s contact details and coordinate the test date swap in person. I designed and developed the full system, transforming a simple problem into a scalable business. That’s how Zwapit was born—from a pain point into a product with real impact.
// ''',
//         image: AppAssets.zwapitIcon,
//         color: AppColors.zwapitColor,
//         features: [
//           "Matchmaking system for driving test date swaps",
//           "Secure in-app payments to unlock contact details",
//           "User profile management for students",
//           "Real-time notifications for matches and updates",
//         ],
//       ),

//       ProjectCardModel(
//         name: "Van Sale",
//         company: 'Falcons Soft',
//         description: '''
// In Jordan, many companies rely on wholesale operations, and when I joined Falcons Soft, my first major project was to rebuild their well-known Van-Sale app—a tool widely trusted in the local market. I took on the challenge of rewriting it completely from scratch, transforming it into a more powerful and modern system.

// Along the way, I introduced key features such as:

// Push notifications to keep sales reps and managers updated in real time
// Google Maps integration for route tracking and customer location
// Advanced reporting tools that provided detailed sales insights for business owners
// This project was my first major challenge—and a meaningful step in taking a simple sales app to a new level of performance and usability.
// ''',
//         image: AppAssets.adminVanSaleIcon,
//         color: AppColors.falconsColor,
//         features: [
//           "Google Maps integration for route and customer location tracking",
//           "Real-time tracking of salesmen locations",
//           "Live monitoring of sales performance per salesman",
//           "Comprehensive sales reports for business owners",
//           "Push notifications for updates and alerts",
//         ],
//       ),

//       ProjectCardModel(
//         name: "E-Survey",
//         company: 'Adjustech',
//         description: '''
// E-Survey was the first major project where I learned and built almost everything from the ground up. The idea was born when Adjusted approached me with a challenge: their surveyors were collecting site data for insurance purposes on paper, then manually returning to the office to create a PDF report. This process was time-consuming, error-prone, and inefficient.

// I developed E-Survey, a dynamic mobile application that completely transformed their workflow. Key features included:

// A fully dynamic survey system where the company could create and update questions at any time without redeploying the app
// A customizable form builder for defining question types and logic
// An encrypted PDF generator that automatically compiles the surveyor’s answers into a professional report
// The ability to edit and regenerate surveys even after submission
// This project was not just a solution—it was the foundation of my growth as a Flutter developer and taught me how to deliver real business value through mobile applications.
// ''',
//         image: AppAssets.eSurveyIcon,
//         color: AppColors.zwapitColor,
//         features: [
//           "Dynamic question management by the admin",
//           "Custom form builder for survey creation",
//           "Offline survey completion and sync",
//           "Encrypted PDF generation with survey data",
//           "Editable survey submissions",
//         ],
//       ),

//       // Add more project cards as needed
//     ];
//   }
}
