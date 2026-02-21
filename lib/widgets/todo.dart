import 'package:flutter/material.dart';
import 'package:portfolio_flutter/constants/colors.dart';

class Todo extends StatefulWidget {
  const Todo({super.key});

  @override
  State<Todo> createState() => _TodoState();
}

class _TodoState extends State<Todo> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _icon1Controller;
  late AnimationController _icon2Controller;
  late AnimationController _icon3Controller;
  late AnimationController _icon4Controller;

  late Animation<double> _fadeAnimation;
  late Animation<double> _icon1Animation;
  late Animation<double> _icon2Animation;
  late Animation<double> _icon3Animation;
  late Animation<double> _icon4Animation;

  @override
  void initState() {
    super.initState();

    // Fade animation for cards
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeIn));

    // Icon animations - each with different duration for variety
    _icon1Controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);
    _icon1Animation = Tween<double>(begin: -8.0, end: 8.0).animate(
      CurvedAnimation(parent: _icon1Controller, curve: Curves.easeInOut),
    );

    _icon2Controller = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    )..repeat(reverse: true);
    _icon2Animation = Tween<double>(begin: -10.0, end: 10.0).animate(
      CurvedAnimation(parent: _icon2Controller, curve: Curves.easeInOut),
    );

    _icon3Controller = AnimationController(
      duration: const Duration(milliseconds: 2200),
      vsync: this,
    )..repeat(reverse: true);
    _icon3Animation = Tween<double>(begin: -9.0, end: 9.0).animate(
      CurvedAnimation(parent: _icon3Controller, curve: Curves.easeInOut),
    );

    _icon4Controller = AnimationController(
      duration: const Duration(milliseconds: 2800),
      vsync: this,
    )..repeat(reverse: true);
    _icon4Animation = Tween<double>(begin: -7.0, end: 7.0).animate(
      CurvedAnimation(parent: _icon4Controller, curve: Curves.easeInOut),
    );

    // Start fade animation
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _icon1Controller.dispose();
    _icon2Controller.dispose();
    _icon3Controller.dispose();
    _icon4Controller.dispose();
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
                child: Transform.translate(
                  offset: Offset(0, 30 * (1 - value)),
                  child: Text(
                    "Que puis-je faire ?",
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
            FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 25,
                    children: [
                      _buildAnimatedCard(
                        icon: Icons.android_sharp,
                        title: "Développement Android",
                        animation: _icon1Animation,
                        color: Colors.green,
                        delay: 0,
                      ),
                      _buildAnimatedCard(
                        icon: Icons.web,
                        title: "Développement web",
                        animation: _icon2Animation,
                        color: Colors.blue,
                        delay: 100,
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 25,
                    children: [
                      _buildAnimatedCard(
                        icon: Icons.apple,
                        title: "Développement iOS",
                        animation: _icon3Animation,
                        color: Colors.grey,
                        delay: 200,
                      ),
                      _buildAnimatedCard(
                        icon: Icons.desktop_windows_outlined,
                        title: "Développement desktop",
                        animation: _icon4Animation,
                        color: Colors.purple,
                        delay: 300,
                      ),
                    ],
                  ),
                ],
              ),
            )
          else
            FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                spacing: 15,
                children: [
                  _buildAnimatedCardMobile(
                    icon: Icons.android_sharp,
                    title: "Développement Android",
                    animation: _icon1Animation,
                    color: Colors.green,
                    delay: 0,
                  ),
                  _buildAnimatedCardMobile(
                    icon: Icons.web,
                    title: "Développement web",
                    animation: _icon2Animation,
                    color: Colors.blue,
                    delay: 100,
                  ),
                  _buildAnimatedCardMobile(
                    icon: Icons.apple,
                    title: "Développement iOS",
                    animation: _icon3Animation,
                    color: Colors.grey,
                    delay: 200,
                  ),
                  _buildAnimatedCardMobile(
                    icon: Icons.desktop_windows_outlined,
                    title: "Développement desktop",
                    animation: _icon4Animation,
                    color: Colors.purple,
                    delay: 300,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAnimatedCard({
    required IconData icon,
    required String title,
    required Animation<double> animation,
    required Color color,
    required int delay,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 600 + delay),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - value)),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(10),
                width: 400,
                decoration: BoxDecoration(
                  color: CustomColor.bgLight2,
                  borderRadius: BorderRadius.circular(5),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: ListTile(
                  leading: AnimatedBuilder(
                    animation: animation,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, animation.value),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(icon, color: color, size: 30),
                        ),
                      );
                    },
                  ),
                  title: Text(
                    title,
                    style: TextStyle(
                      color: CustomColor.whitePrimary,
                      fontSize: 20,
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

  Widget _buildAnimatedCardMobile({
    required IconData icon,
    required String title,
    required Animation<double> animation,
    required Color color,
    required int delay,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 600 + delay),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - value)),
            child: Container(
              width: 300,
              decoration: BoxDecoration(
                color: CustomColor.bgLight2,
                borderRadius: BorderRadius.circular(5),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: ListTile(
                leading: AnimatedBuilder(
                  animation: animation,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, animation.value),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(icon, color: color, size: 24),
                      ),
                    );
                  },
                ),
                title: Text(
                  title,
                  style: TextStyle(color: CustomColor.whitePrimary),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
