import 'package:flutter/material.dart';
import 'package:portfolio_flutter/constants/colors.dart';

class Education extends StatefulWidget {
  const Education({super.key});

  @override
  State<Education> createState() => _EducationState();
}

class _EducationState extends State<Education> with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _fadeAnimations;
  late List<Animation<Offset>> _slideAnimations;
  late AnimationController _titleController;
  late Animation<double> _titleFade;
  late Animation<double> _titleScale;

  final List<Map<String, String>> _educationItems = [
    {
      'year': '2026',
      'title': 'Master Professionnel en génie logiciel et base de données (M2)',
      'school': 'École Nationale d\'Informatique',
      'icon': '🎓',
    },
    {
      'year': '2024',
      'title': 'Licence Professionnelle en génie logiciel et base de données',
      'school': 'École Nationale d\'Informatique',
      'icon': '📘',
    },
    {
      'year': '2021',
      'title': 'Baccalauréat série C',
      'school': 'Lycée Sainte Marie Farafangana',
      'icon': '📜',
    },
  ];

  @override
  void initState() {
    super.initState();

    // Title animation
    _titleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _titleFade = CurvedAnimation(parent: _titleController, curve: Curves.easeOut);
    _titleScale = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _titleController, curve: Curves.easeOutBack),
    );

    // Card animations
    _controllers = List.generate(
      _educationItems.length,
      (i) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 600),
      ),
    );

    _fadeAnimations = _controllers
        .map((c) => CurvedAnimation(parent: c, curve: Curves.easeOut))
        .toList();

    _slideAnimations = _controllers
        .map((c) => Tween<Offset>(
              begin: const Offset(0, 0.35),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: c, curve: Curves.easeOutCubic)))
        .toList();

    _startAnimations();
  }

  void _startAnimations() async {
    _titleController.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    for (int i = 0; i < _controllers.length; i++) {
      await Future.delayed(const Duration(milliseconds: 160));
      if (mounted) _controllers[i].forward();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Container(
      width: double.infinity,
      padding: isMobile
          ? const EdgeInsets.fromLTRB(24, 64, 24, 64)
          : const EdgeInsets.fromLTRB(50, 90, 50, 90),
      color: CustomColor.bgLight1,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Animated title
              FadeTransition(
                opacity: _titleFade,
                child: ScaleTransition(
                  scale: _titleScale,
                  child: Column(
                    children: [
                      
                      const SizedBox(height: 16),
                      const Text(
                        "Parcours académique",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: CustomColor.yellowPrimary,
                          height: 1.2,
                        ),
                      ),
                      // const SizedBox(height: 10),
                      // Container(
                      //   width: 48,
                      //   height: 3,
                      //   decoration: BoxDecoration(
                      //     color: CustomColor.yellowPrimary,
                      //     borderRadius: BorderRadius.circular(2),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 50),

              // Timeline
              Stack(
                children: [
                  // Vertical line
                  Positioned(
                    left: isMobile ? 24 : 30,
                    top: 28,
                    bottom: 28,
                    width: 2,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            CustomColor.yellowPrimary.withOpacity(0.9),
                            CustomColor.yellowPrimary.withOpacity(0.2),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Column(
                    children: List.generate(_educationItems.length, (index) {
                      final item = _educationItems[index];
                      final isLast = index == _educationItems.length - 1;
                      return Column(
                        children: [
                          SlideTransition(
                            position: _slideAnimations[index],
                            child: FadeTransition(
                              opacity: _fadeAnimations[index],
                              child: _EducationCard(
                                year: item['year']!,
                                title: item['title']!,
                                school: item['school']!,
                                icon: item['icon']!,
                                isMobile: isMobile,
                              ),
                            ),
                          ),
                          if (!isLast) const SizedBox(height: 20),
                        ],
                      );
                    }),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EducationCard extends StatefulWidget {
  final String year;
  final String title;
  final String school;
  final String icon;
  final bool isMobile;

  const _EducationCard({
    required this.year,
    required this.title,
    required this.school,
    required this.icon,
    required this.isMobile,
  });

  @override
  State<_EducationCard> createState() => _EducationCardState();
}

class _EducationCardState extends State<_EducationCard>
    with SingleTickerProviderStateMixin {
  bool _hovered = false;
  late AnimationController _hoverController;
  late Animation<double> _hoverScale;
  late Animation<double> _glowOpacity;

  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _hoverScale = Tween<double>(begin: 1.0, end: 1.018).animate(
      CurvedAnimation(parent: _hoverController, curve: Curves.easeOut),
    );
    _glowOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _hoverController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _hoverController.dispose();
    super.dispose();
  }

  void _onHover(bool hovered) {
    setState(() => _hovered = hovered);
    if (hovered) {
      _hoverController.forward();
    } else {
      _hoverController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final dotSize = 18.0;
    final leftOffset = widget.isMobile ? 24.0 : 30.0;

    return MouseRegion(
      onEnter: (_) => _onHover(true),
      onExit: (_) => _onHover(false),
      cursor: SystemMouseCursors.click,
      child: ScaleTransition(
        scale: _hoverScale,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Timeline dot
            SizedBox(
              width: leftOffset * 2 + dotSize,
              child: Column(
                children: [
                  const SizedBox(height: 26),
                  AnimatedBuilder(
                    animation: _glowOpacity,
                    builder: (context, child) => Container(
                      width: dotSize,
                      height: dotSize,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: CustomColor.yellowPrimary,
                        boxShadow: [
                          BoxShadow(
                            color: CustomColor.yellowPrimary
                                .withOpacity(0.6 * _glowOpacity.value),
                            blurRadius: 14,
                            spreadRadius: 3,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF0F1117),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 16),

            // Card
            Expanded(
              child: AnimatedBuilder(
                animation: _glowOpacity,
                builder: (context, child) => Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: const Color(0xFF1C2030),
                    border: Border.all(
                      color: Color.lerp(
                        const Color(0xFF2A2F45),
                        CustomColor.yellowPrimary,
                        _glowOpacity.value * 0.5,
                      )!,
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                      BoxShadow(
                        color: CustomColor.yellowPrimary
                            .withOpacity(0.07 * _glowOpacity.value),
                        blurRadius: 24,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: child,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Icon bubble
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: CustomColor.yellowPrimary.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color:
                                CustomColor.yellowPrimary.withOpacity(0.25),
                            width: 1,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            widget.icon,
                            style: const TextStyle(fontSize: 22),
                          ),
                        ),
                      ),

                      const SizedBox(width: 16),

                      // Text
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Year badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 3),
                              decoration: BoxDecoration(
                                color:
                                    CustomColor.yellowPrimary.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                widget.year,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: CustomColor.yellowPrimary,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              widget.title,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(
                                  Icons.school_outlined,
                                  size: 13,
                                  color: Color(0xFF7A8099),
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Text(
                                    widget.school,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF7A8099),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}