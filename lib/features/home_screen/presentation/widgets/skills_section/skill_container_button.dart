import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:portfolio/core/constants/assets.dart';
import 'package:portfolio/core/constants/colors.dart';
import 'package:portfolio/core/widgets/texts/main_text.dart';
import 'package:portfolio/core/widgets/texts/text_enum/text_type.dart';
import 'package:portfolio/features/home_screen/domain/skill_button_model.dart';
import 'package:portfolio/features/home_screen/presentation/widgets/skills_section/skill_description_screen.dart';
import 'package:portfolio/main.dart';

class SkillContainerButton extends StatefulWidget {
  final SkillButtonModel skill;
  const SkillContainerButton({super.key, required this.skill});

  @override
  State<SkillContainerButton> createState() => _SkillContainerButtonState();
}

class _SkillContainerButtonState extends State<SkillContainerButton>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    // Single animation controller for both scale and color
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );

    // Scale animation - makes the button bigger then back to normal
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1, // Smaller scale for smoother effect
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic, // Smoother curve
    ));

    // Color animation - changes color during animation
    _colorAnimation = ColorTween(
      begin: AppColors.kSurfaceColor,
      end: AppColors.primary.withOpacity(0.8), // Subtle color change
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTap() async {
    // Show the skill description dialog
    await _showSkillDialog();

    // After dialog is closed, show the animation
    _playButtonAnimation();
  }

  _showSkillDialog() async {
    return Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black54,
        transitionDuration: Duration(milliseconds: 100),
        pageBuilder: (_, __, ___) => SkillDialogContent(skill: widget.skill),
        // transitionsBuilder: (_, animation, __, child) {
        //   // return FadeTransition(opacity: animation, child: child);
        // },
      ),
    );
  }

  void _playButtonAnimation() async {
    // Start the animation
    _animationController.forward();
    // Wait for animation to reach peak, then reverse
    await Future.delayed(const Duration(milliseconds: 200));
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final currentStartColor = AppColors.kSurfaceColor;
    final currentEndColor = AppColors.primary.withOpacity(0.8);

    _colorAnimation = ColorTween(
      begin: currentStartColor,
      end: currentEndColor,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: GestureDetector(
        onTap: _handleTap,
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                decoration: BoxDecoration(
                  color: _colorAnimation.value ??
                      AppColors.secondaryButtonBackground,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withOpacity(0.2),
                      blurRadius: 10,
                      spreadRadius: 1,
                      offset: const Offset(0, 5),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(20),
                ),
                width: Get.width * 0.5,
                padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Hero(
                      tag: 'skill_icon_${widget.skill.skillName}',
                      child: Image.asset(
                        widget.skill.skillIconPath,
                        width: isMobileSkills(context) ? 20.w : 30,
                      ),
                    ),
                    Expanded(
                      child: MainText(
                        text: widget.skill.skillName,
                        textStyleConfig: TextType.text.lg.regular,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Icon(
                      Icons.info_outline,
                      size: 15,
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
