import 'package:flutter/material.dart';
import 'package:portfolio_flutter/constants/colors.dart';
import 'dart:math' as math;

class Skills extends StatefulWidget {
  const Skills({super.key});

  @override
  State<Skills> createState() => _SkillsState();
}

class _SkillsState extends State<Skills> with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  final List<Map<String, dynamic>> _skillCategories = [
    {
      'title': 'Langages de programmation :',
      'skills': ["HTML5", "CSS", "JavaScript", "Php", "Dart", "Node.js"],
    },
    {
      'title': 'Frameworks / Librairies :',
      'skills': [
        "Laravel",
        "Express.js",
        "Flutter",
        "React.js",
        "React Native",
        "Tailwind"
      ],
    },
    {
      'title': 'Bases de données :',
      'skills': ["MySQL", "MongoDB", "PostgreSQL", "Firebase"],
    },
    {
      'title': 'Outils / Plateformes de développement :',
      'skills': ["Git", "GitHub", "Docker", "Trello", "Xampp", "WampServer"],
    },
    {
      'title': 'Méthodologies :',
      'skills': ["Merise", "UML", "Agile"],
    },
  ];

  int get _totalSkills {
    return _skillCategories.fold(
        0, (sum, category) => sum + (category['skills'] as List).length);
  }

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _controllers = List.generate(
      _totalSkills,
      (index) => AnimationController(
        duration: Duration(milliseconds: 1800 + (index * 100) % 1000),
        vsync: this,
      )..repeat(reverse: true),
    );

    _animations = _controllers.map((controller) {
      final randomOffset = (math.Random().nextDouble() * 10) - 5;
      return Tween<double>(
        begin: -8.0 + randomOffset,
        end: 8.0 + randomOffset,
      ).animate(
        CurvedAnimation(parent: controller, curve: Curves.easeInOut),
      );
    }).toList();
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
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;

    return Container(
      width: screenWidth,
      padding: screenWidth < 600.0
          ? const EdgeInsets.fromLTRB(25, 60, 25, 60)
          : const EdgeInsets.fromLTRB(50, 80, 50, 80),
      color: CustomColor.bgLight1,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.scale(
                  scale: value,
                  child: Text(
                        "Compétences techniques",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: CustomColor.yellowPrimary,
                          height: 1.2,
                        ),
                      ),
                ),
              );
            },
          ),

          if (screenWidth < 600.0)
            const SizedBox(height: 30)
          else
            const SizedBox(height: 40),

          if (screenWidth >= 800.0)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 150),
              child: Column(
                spacing: 35,
                children: List.generate(
                  _skillCategories.length,
                  (index) => _buildSkillRowDesktop(
                    index: index,
                    category: _skillCategories[index],
                  ),
                ),
              ),
            )
          else
            Column(
              children: List.generate(
                _skillCategories.length,
                (index) {
                  if (index > 0) {
                    return Column(
                      children: [
                        const SizedBox(height: 30),
                        _buildSkillColumnMobile(
                          index: index,
                          category: _skillCategories[index],
                        ),
                      ],
                    );
                  }
                  return _buildSkillColumnMobile(
                    index: index,
                    category: _skillCategories[index],
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSkillRowDesktop({
    required int index,
    required Map<String, dynamic> category,
  }) {
    final skills = category['skills'] as List<String>;
    final startIndex = _getStartIndex(index);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 800 + index * 100),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(50 * (1 - value), 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Text(
                    category['title'],
                    style: TextStyle(
                      color: CustomColor.whitePrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ...skills.asMap().entries.map((entry) {
                  final skillIndex = startIndex + entry.key;
                  final skill = entry.value;
                  return _buildAnimatedBadge(skill, skillIndex);
                }).toList(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSkillColumnMobile({
    required int index,
    required Map<String, dynamic> category,
  }) {
    final skills = category['skills'] as List<String>;
    final startIndex = _getStartIndex(index);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 800 + index * 100),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - value)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Text(
                    category['title'],
                    style: TextStyle(
                      color: CustomColor.whitePrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 15,
                  children: skills.asMap().entries.map((entry) {
                    final skillIndex = startIndex + entry.key;
                    final skill = entry.value;
                    return _buildAnimatedBadgeMobile(skill, skillIndex);
                  }).toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  int _getStartIndex(int categoryIndex) {
    int startIndex = 0;
    for (int i = 0; i < categoryIndex; i++) {
      startIndex += (_skillCategories[i]['skills'] as List).length;
    }
    return startIndex;
  }

  Widget _buildAnimatedBadge(String skill, int index) {
    if (index >= _animations.length) return const SizedBox.shrink();

    return AnimatedBuilder(
      animation: _animations[index],
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animations[index].value),
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: Duration(milliseconds: 600 + index * 50),
              curve: Curves.elasticOut,
              builder: (context, scale, child) {
                return Transform.scale(
                  scale: scale,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          CustomColor.bgLight2,
                          CustomColor.bgLight2.withOpacity(0.8),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: CustomColor.yellowPrimary,
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: CustomColor.yellowPrimary.withOpacity(0.2),
                          blurRadius: 8,
                          spreadRadius: 1,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      skill,
                      style: TextStyle(
                        color: CustomColor.whitePrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnimatedBadgeMobile(String skill, int index) {
    if (index >= _animations.length) return const SizedBox.shrink();

    return AnimatedBuilder(
      animation: _animations[index],
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animations[index].value),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: Duration(milliseconds: 600 + index * 50),
            curve: Curves.elasticOut,
            builder: (context, scale, child) {
              return Transform.scale(
                scale: scale,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        CustomColor.bgLight2,
                        CustomColor.bgLight2.withOpacity(0.8),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: CustomColor.yellowPrimary,
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: CustomColor.yellowPrimary.withOpacity(0.15),
                        blurRadius: 6,
                        spreadRadius: 1,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    skill,
                    style: TextStyle(
                      color: CustomColor.whitePrimary,
                      fontSize: 13,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}