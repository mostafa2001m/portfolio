import 'package:portfolio/core/constants/assets.dart';

class ExperienceCardModel {
  final String companyName;
  final String position;
  final String duration;
  final String description;
  final String image;
  final List<String> technologies;

  ExperienceCardModel({
    required this.technologies,
    required this.companyName,
    required this.image,
    required this.position,
    required this.duration,
    required this.description,
  });

  static List<ExperienceCardModel> generateExperienceCards() {
    return [
      ExperienceCardModel(
  companyName: "MAKE WORK FLOW",
  position: "Senior Software Developer",
  duration: "Aug 2025 - Present",
  image: AppAssets.makeWorkFlowIcon,
  description: '''
At MAKE WORK FLOW, I played a pivotal role in building and scaling the technical team from its early stages, contributing to foundational processes and hiring. I led a cross-functional team, ensuring high productivity and seamless collaboration across diverse technical backgrounds.

I spearheaded the design and delivery of a flagship AI assistant application, which provided significant measurable value by automating client workflows and enhancing operational efficiency. Beyond application development, I managed customer success by building strong client relationships and ensuring a high-quality user experience.

A core part of my role involved implementing and maintaining robust solutions using Azure DevOps services to support both internal development lifecycles and complex client projects.
''',
  technologies: [
    "Flutter",
    "Azure DevOps",
    "AI Integration",
    "Automation",
    "Team Leadership",
    "Workflow Optimization"
  ],
),
      ExperienceCardModel(
        companyName: "Material Insights",
        position: "Mobile Developer",
        duration: "Jan 2025 - Aug 2025",
        image: AppAssets.materialInsightsIcon,
        description: '''
At Material Insights, I was responsible for end-to-end development of mobile applications using Flutter. My focus was on building highly responsive and dynamic apps that allowed non-developers to modify and manage functionality without code changes. This involved implementing modular, scalable architectures and developing flexible UIs adaptable to various devices and user needs.

In addition to mobile development, I also handled the back-end infrastructure, ensuring seamless data flow between the client and server. This included designing and maintaining RESTful APIs, managing databases, and integrating authentication and real-time features where needed.

My contributions helped reduce the dependency on developers for app changes and significantly improved overall maintainability and user experience.
''',
        technologies: [
          "Flutter",
          "Firebase",
          "RESTful APIs",
          "Spring Boot",
          "Docker"
        ],
      ),
      ExperienceCardModel(
        companyName: "Index",
        position: "Flutter Developer (Part-Time)",
        duration: "Aug 2024 – Feb 2025",
        image: AppAssets.indexIcon,
        description: '''
While working part-time at Index, I developed multiple mobile applications using Flutter that were tailored for international clients across various industries. These applications were designed with scalability, performance, and modern UI/UX standards in mind.

Several of the apps I worked on were successfully launched and adopted by a large user base, showcasing their commercial success and robust quality. My role involved working closely with the design and product teams to ensure client satisfaction and efficient delivery timelines.

This experience helped me refine my skills in rapid development, cross-platform deployment, and client-focused app customization for global markets.
''',
        technologies: ["Flutter", "Firebase", "REST APIs", "GetX", "Provider"],
      ),
      ExperienceCardModel(
        companyName: "Falcons Soft",
        position: "Mobile Developer",
        duration: "Feb 2024 - Dec 2024",
        image: AppAssets.falconsSoftIcon,
        description: '''
At Falcons Soft, I contributed to various systems across multiple industries, focusing on building scalable and efficient Flutter apps. I led the development of a full cloud-based POS system with offline mode, real-time synchronization, and a modular architecture.

I collaborated with backend teams to optimize SQL queries, database structure, and API performance, gaining valuable backend and integration experience.

I also worked with third-party SDKs (e.g., thermal printers and barcode scanners) and helped connect apps to external systems for seamless real-time data exchange and hardware integration.
''',
        technologies: [
          "Flutter",
          "SQL",
          "RESTful APIs",
          "Firebase",
          "GetX",
          "Printer SDKs",
          "Integration APIs"
        ],
      ),
      ExperienceCardModel(
        companyName: "Adjustech",
        position: "Mobile Developer (Contract)",
        duration: "Aug 2023 – Dec 2023",
        image: AppAssets.adjustechIcon,
        description: '''
At Adjustech, I worked on a temporary contract to design and develop a custom mobile application that automated internal workflows and significantly streamlined operations. The app was tailored to the company's specific processes, helping them move away from manual work and adopt a more efficient, digital-first approach.

In addition to app development, I actively contributed to the foundation of the company's IT department. I provided technical guidance on infrastructure setup, best practices, and future scalability considerations to support ongoing digital transformation.

This project-based role concluded successfully upon delivering the completed application and IT setup, equipping Adjustech with tools to continue operating more efficiently.
''',
        technologies: [
          "Flutter",
          "Firebase",
          "RESTful APIs",
        ],
      ),
    ];
  }
}
