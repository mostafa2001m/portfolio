import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:math' as math;

import 'package:portfolio/core/constants/assets.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/features/home_screen/domain/project_card_model.dart';
import 'package:portfolio/features/home_screen/presentation/view_model/home_controller.dart';
import 'package:url_launcher/url_launcher.dart';

class FloatingCirclesScreen extends StatefulWidget {
  final ProjectCardModel? project;
  const FloatingCirclesScreen({super.key, required this.project});

  @override
  State<FloatingCirclesScreen> createState() => _FloatingCirclesScreenState();
}

class _FloatingCirclesScreenState extends State<FloatingCirclesScreen>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<Offset>> _animations;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  void _setupAnimations() {
    _controllers = List.generate(
      3,
      (index) => AnimationController(
        duration: Duration(seconds: 3 + index), // Different speeds
        vsync: this,
      ),
    );

    _animations = _controllers.asMap().entries.map((entry) {
      int index = entry.key;
      AnimationController controller = entry.value;

      return Tween<Offset>(
        begin: const Offset(0, 0),
        end: Offset(
          (math.sin(index * math.pi / 3) * 0.3), // Subtle X movement
          (math.cos(index * math.pi / 3) * 0.2), // Subtle Y movement
        ),
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ));
    }).toList();

    // Start animations with different phases
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 500), () {
        if (mounted) {
          _controllers[i].repeat(reverse: true);
        }
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      // backgroundColor: const Color(0xFF1A1A2E),
      child: Stack(
        children: [
          // Background gradient

          // Circle 1 - Top Left
          if (widget.project != null &&
              widget.project!.googlePlayLink.isNotEmpty)
            AnimatedBuilder(
              animation: _animations[0],
              builder: (context, child) {
                return Positioned(
                  left: size.width * 0.15 + _animations[0].value.dx * 30,
                  top: size.height * 0.25 + _animations[0].value.dy * 25,
                  child: InkWell(
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      final Uri uri = Uri.parse(widget.project!.googlePlayLink);

                      if (await canLaunchUrl(uri)) {
                        await launchUrl(uri,
                            webOnlyWindowName: '_blank'); // opens in a new tab
                      } else {
                        throw 'Could not launch ';
                      }
                    },
                    child: _buildFloatingCircle(
                      color: const Color(0xFF34A853),
                      size: 120,
                      image: AppAssets.googlePlay,
                    ),
                  ),
                );
              },
            ),

          // Circle 2 - Top Right
          if (widget.project != null && widget.project!.appStoreLink.isNotEmpty)
            AnimatedBuilder(
              animation: _animations[1],
              builder: (context, child) {
                return Positioned(
                  right: size.width * 0.15 + _animations[1].value.dx * 30,
                  top: size.height * 0.25 + _animations[1].value.dy * 25,
                  child: InkWell(
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      final Uri uri = Uri.parse(widget.project!.appStoreLink);

                      if (await canLaunchUrl(uri)) {
                        await launchUrl(uri,
                            webOnlyWindowName: '_blank'); // opens in a new tab
                      } else {
                        throw 'Could not launch ';
                      }
                    },
                    child: _buildFloatingCircle(
                      color: const Color(0xFF0D96F6),
                      size: 120,
                      image: AppAssets.appStoreIcon,
                    ),
                  ),
                );
              },
            ),

          // Circle 3 - Bottom Center
          AnimatedBuilder(
            animation: _animations[2],
            builder: (context, child) {
              return Positioned(
                left: (size.width - 120) / 1.8 + _animations[2].value.dx * 0,
                bottom: size.height * 0.4 + _animations[2].value.dy * 30,
                child: InkWell(
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () {
                    Get.find<HomeController>().selectedProject = null;
                    Get.find<HomeController>().isProjectPressed = false;
                    Get.find<HomeController>().update(['home_screen']);
                  },
                  child: _buildFloatingCircle(
                    color: AppColors.secondaryAlwaysBlack,
                    size: 80,
                    icon: Icons.close,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingCircle(
      {required Color color,
      required double size,
      IconData? icon,
      String? image}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          center: const Alignment(-0.3, -0.3),
          radius: 0.8,
          colors: [color, color],
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 25,
            spreadRadius: 5,
          ),
          BoxShadow(
            color: color.withOpacity(0.2),
            blurRadius: 50,
            spreadRadius: 10,
          ),
        ],
      ),
      child: Center(
        child: icon == null
            ? Image.asset(
                image!,
                width: size * 0.3,
              )
            : Icon(
                icon,
                color: Colors.white.withOpacity(0.9),
                size: size * 0.3,
              ),
      ),
    );
  }
}

// Alternative version with more organic movement
class OrganicFloatingCircles extends StatefulWidget {
  const OrganicFloatingCircles({Key? key}) : super(key: key);

  @override
  State<OrganicFloatingCircles> createState() => _OrganicFloatingCirclesState();
}

class _OrganicFloatingCirclesState extends State<OrganicFloatingCircles>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _rotationAnimations;
  late List<Animation<Offset>> _positionAnimations;

  @override
  void initState() {
    super.initState();
    _setupOrganicAnimations();
  }

  void _setupOrganicAnimations() {
    _controllers = List.generate(3, (index) {
      return AnimationController(
        duration: Duration(seconds: 4 + (index * 2)), // Varying durations
        vsync: this,
      );
    });

    _rotationAnimations = _controllers.map((controller) {
      return Tween<double>(begin: 0, end: 2 * math.pi).animate(
        CurvedAnimation(parent: controller, curve: Curves.linear),
      );
    }).toList();

    _positionAnimations = _controllers.asMap().entries.map((entry) {
      int index = entry.key;
      return Tween<Offset>(
        begin: Offset.zero,
        end: Offset(
          math.cos(index * 2 * math.pi / 3) * 0.15,
          math.sin(index * 2 * math.pi / 3) * 0.1,
        ),
      ).animate(CurvedAnimation(
        parent: entry.value,
        curve: Curves.easeInOut,
      ));
    }).toList();

    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 800), () {
        if (mounted) {
          _controllers[i].repeat();
        }
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1421),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1A1A2E),
              Color(0xFF16213E),
              Color(0xFF0F1419),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Circle 1 - Top Left
            AnimatedBuilder(
              animation: Listenable.merge(
                  [_rotationAnimations[0], _positionAnimations[0]]),
              builder: (context, child) {
                return Positioned(
                  left:
                      size.width * 0.15 + _positionAnimations[0].value.dx * 40,
                  top: size.height * 0.3 + _positionAnimations[0].value.dy * 30,
                  child: Transform.rotate(
                    angle: _rotationAnimations[0].value * 0.2,
                    child: _buildOrganicCircle(
                      primaryColor: const Color(0xFF74B9FF),
                      secondaryColor: const Color(0xFF0984E3),
                      size: 110,
                    ),
                  ),
                );
              },
            ),

            // Circle 2 - Top Right
            AnimatedBuilder(
              animation: Listenable.merge(
                  [_rotationAnimations[1], _positionAnimations[1]]),
              builder: (context, child) {
                return Positioned(
                  right:
                      size.width * 0.15 + _positionAnimations[1].value.dx * 40,
                  top: size.height * 0.3 + _positionAnimations[1].value.dy * 30,
                  child: Transform.rotate(
                    angle: _rotationAnimations[1].value * -0.15,
                    child: _buildOrganicCircle(
                      primaryColor: const Color(0xFFFD79A8),
                      secondaryColor: const Color(0xFFE84393),
                      size: 110,
                    ),
                  ),
                );
              },
            ),

            // Circle 3 - Bottom Center
            AnimatedBuilder(
              animation: Listenable.merge(
                  [_rotationAnimations[2], _positionAnimations[2]]),
              builder: (context, child) {
                return Positioned(
                  left: (size.width - 110) / 2 +
                      _positionAnimations[2].value.dx * 45,
                  bottom:
                      size.height * 0.3 + _positionAnimations[2].value.dy * 35,
                  child: Transform.rotate(
                    angle: _rotationAnimations[2].value * 0.1,
                    child: _buildOrganicCircle(
                      primaryColor: const Color(0xFF00B894),
                      secondaryColor: const Color(0xFF00CEC9),
                      size: 110,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrganicCircle({
    required Color primaryColor,
    required Color secondaryColor,
    required double size,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          center: const Alignment(-0.4, -0.4),
          radius: 1.2,
          colors: [
            primaryColor.withOpacity(0.9),
            secondaryColor.withOpacity(0.6),
            primaryColor.withOpacity(0.3),
          ],
          stops: const [0.0, 0.7, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.3),
            blurRadius: 30,
            spreadRadius: 0,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: primaryColor.withOpacity(0.1),
            blurRadius: 60,
            spreadRadius: 10,
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(0.1),
            width: 1,
          ),
        ),
      ),
    );
  }
}
