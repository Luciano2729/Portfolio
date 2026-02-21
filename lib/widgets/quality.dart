import 'package:flutter/material.dart';
import 'package:portfolio_flutter/constants/colors.dart';

class Quality extends StatefulWidget {
  const Quality({super.key});

  @override
  State<Quality> createState() => _QualityState();
}

class _QualityState extends State<Quality> with TickerProviderStateMixin {
  late List<AnimationController> _iconControllers;
  late List<Animation<double>> _iconAnimations;

  final List<Map<String, dynamic>> _qualities = [
    {
      'icon': Icons.rocket_launch,
      'title': 'Esprit orienté pratique',
      'description':
          'Je privilégie l\'action et la réalisation concrète de projets (applications Flutter, systèmes Laravel, applications offline).',
      'color': Colors.orange,
    },
    {
      'icon': Icons.architecture,
      'title': 'Sens de l\'architecture',
      'description':
          'Je conçois des structures propres et évolutives (bases de données relationnelles, organisation modulaire du code).',
      'color': Colors.blue,
    },
    {
      'icon': Icons.psychology,
      'title': 'Persévérance',
      'description':
          'Face aux bugs, aux refus de publication ou aux contraintes techniques, je cherche des solutions jusqu\'à résolution complète.',
      'color': Colors.green,
    },
    {
      'icon': Icons.business_center,
      'title': 'Vision produit & business',
      'description':
          'Je développe des applications en pensant à l\'utilité réelle, à la monétisation et à l\'expérience utilisateur.',
      'color': Colors.purple,
    },
    {
      'icon': Icons.auto_graph,
      'title': 'Apprentissage continu',
      'description':
          'Je progresse constamment en améliorant mes compétences en Flutter, Laravel, architecture logicielle et optimisation d\'applications.',
      'color': Colors.teal,
    },
  ];

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _iconControllers = List.generate(
      _qualities.length,
      (index) => AnimationController(
        duration: Duration(milliseconds: 2000 + (index * 200)),
        vsync: this,
      )..repeat(reverse: true),
    );

    _iconAnimations = _iconControllers.asMap().entries.map((entry) {
      return Tween<double>(
        begin: -8.0,
        end: 8.0,
      ).animate(
        CurvedAnimation(parent: entry.value, curve: Curves.easeInOut),
      );
    }).toList();
  }

  @override
  void dispose() {
    for (var controller in _iconControllers) {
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
                        "Qualités professionnelles",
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

          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 30 * (1 - value)),
                  child: Padding(
                    padding: screenWidth < 600.0
                        ? const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 20)
                        : const EdgeInsets.symmetric(
                            horizontal: 250, vertical: 30),
                    child: Text(
                      "Développeur orienté solution, passionné par la création d'applications utiles et performantes. J'aime concevoir des architectures propres, optimiser les bases de données et développer des applications mobiles et web robustes.",
                      style: TextStyle(
                        fontSize: screenWidth < 600.0 ? 16 : 18,
                        color: CustomColor.whitePrimary,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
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
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 35,
                  children: [
                    _buildQualityCard(
                      index: 0,
                      screenWidth: screenWidth,
                      slideFromLeft: true,
                    ),
                    _buildQualityCard(
                      index: 1,
                      screenWidth: screenWidth,
                      slideFromLeft: true,
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 25,
                  children: [
                    _buildQualityCard(
                      index: 2,
                      screenWidth: screenWidth,
                      slideFromLeft: false,
                    ),
                    _buildQualityCard(
                      index: 3,
                      screenWidth: screenWidth,
                      slideFromLeft: false,
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 25,
                  children: [
                    _buildQualityCard(
                      index: 4,
                      screenWidth: screenWidth,
                      slideFromLeft: true,
                    ),
                  ],
                ),
              ],
            )
          else
            Column(
              spacing: 20,
              children: [
                _buildQualityCardMobile(
                  index: 0,
                  screenWidth: screenWidth,
                  slideFromLeft: true,
                ),
                _buildQualityCardMobile(
                  index: 1,
                  screenWidth: screenWidth,
                  slideFromLeft: true,
                ),
                _buildQualityCardMobile(
                  index: 2,
                  screenWidth: screenWidth,
                  slideFromLeft: false,
                ),
                _buildQualityCardMobile(
                  index: 3,
                  screenWidth: screenWidth,
                  slideFromLeft: false,
                ),
                _buildQualityCardMobile(
                  index: 4,
                  screenWidth: screenWidth,
                  slideFromLeft: true,
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildQualityCard({
    required int index,
    required double screenWidth,
    required bool slideFromLeft,
  }) {
    final quality = _qualities[index];

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 800 + (index * 100)),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(
              slideFromLeft ? -100 * (1 - value) : 100 * (1 - value),
              0,
            ),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Container(
                width: 400,
                decoration: BoxDecoration(
                  color: CustomColor.bgLight2,
                  borderRadius: BorderRadius.circular(12),
                  // boxShadow: [
                  //   BoxShadow(
                  //     // color: quality['color'],
                  //     // blurRadius: 15,
                  //     spreadRadius: 2,
                  //     offset: const Offset(0, 4),
                  //   ),
                  // ],
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: AnimatedBuilder(
                    animation: _iconAnimations[index],
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, _iconAnimations[index].value),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: quality['color'].withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: quality['color'].withOpacity(0.1),
                                blurRadius: 8,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Icon(
                            quality['icon'],
                            color: quality['color'],
                            size: 32,
                          ),
                        ),
                      );
                    },
                  ),
                  title: Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      quality['title'],
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                        color: CustomColor.yellowSecondary,
                      ),
                    ),
                  ),
                  subtitle: Text(
                    quality['description'],
                    style: TextStyle(
                      fontSize: 16,
                      color: CustomColor.whitePrimary,
                      height: 1.4,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildQualityCardMobile({
    required int index,
    required double screenWidth,
    required bool slideFromLeft,
  }) {
    final quality = _qualities[index];

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 800 + (index * 100)),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(
              slideFromLeft ? -80 * (1 - value) : 80 * (1 - value),
              0,
            ),
            child: Container(
              width: 300,
              decoration: BoxDecoration(
                color: CustomColor.bgLight2,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: quality['color'].withOpacity(0.15),
                    blurRadius: 12,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                leading: AnimatedBuilder(
                  animation: _iconAnimations[index],
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, _iconAnimations[index].value),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: quality['color'].withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: quality['color'].withOpacity(0.1),
                              blurRadius: 6,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Icon(
                          quality['icon'],
                          color: quality['color'],
                          size: 26,
                        ),
                      ),
                    );
                  },
                ),
                title: Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    quality['title'],
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                      color: CustomColor.yellowSecondary,
                    ),
                  ),
                ),
                subtitle: Text(
                  quality['description'],
                  style: TextStyle(
                    fontSize: 14,
                    color: CustomColor.whitePrimary,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}