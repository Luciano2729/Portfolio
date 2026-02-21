import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio_flutter/constants/colors.dart';
import 'package:portfolio_flutter/utils/app_textstyles.dart';
import 'package:url_launcher/url_launcher.dart';

class Main extends StatefulWidget {
  const Main({super.key});

  @override
  State<Main> createState() => _MainState();
}

class _MainState extends State<Main> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;

  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Fade animation
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeIn));

    // Slide animation
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _slideAnimation =
        Tween<Offset>(begin: const Offset(-0.5, 0), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    // Scale animation for profile image
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    // Start animations
    _fadeController.forward();
    _slideController.forward();
    Future.delayed(const Duration(milliseconds: 300), () {
      _scaleController.forward();
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  Future<void> downloadCV() async {
    final Uri url = Uri.parse(
      "https://portfolio-randrianasolo.netlify.app/cv.pdf",
    );

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception("Impossible d'ouvrir le CV");
    }
  }

  Future<void> _openWhatsApp() async {
    final Uri url = Uri.parse("https://wa.me/261348172865");

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception("Impossible d'ouvrir WhatsApp");
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;

    return Container(
      height: screenWidth >= 600.0 ? 500 : 350,
      constraints: const BoxConstraints(minHeight: 180.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SlideTransition(
            position: _slideAnimation,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (screenWidth < 900.0)
                    ScaleTransition(
                      scale: _scaleAnimation,
                      child: _buildProfileImage(70),
                    ),
                  const SizedBox(height: 20),
                  _buildAnimatedText(screenWidth),
                  const SizedBox(height: 20),
                  _buildAnimatedButtons(screenWidth),
                ],
              ),
            ),
          ),
          if (screenWidth >= 900.0)
            ScaleTransition(
              scale: _scaleAnimation,
              child: _buildProfileImage(150),
            ),
        ],
      ),
    );
  }

  Widget _buildProfileImage(double radius) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 1500),
      builder: (context, value, child) {
        return Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: CustomColor.yellowPrimary.withOpacity(0.3 * value),
                blurRadius: 20 * value,
                spreadRadius: 5 * value,
              ),
            ],
          ),
          child: CircleAvatar(
            radius: radius,
            backgroundImage: const AssetImage("assets/images/profile.jpg"),
          ),
        );
      },
    );
  }

  Widget _buildAnimatedText(double screenWidth) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  color: CustomColor.whitePrimary,
                  fontSize: screenWidth >= 600.0 ? 32 : 20,
                  fontWeight: FontWeight.w600,
                  height: 1.5,
                ),
                children: [
                  const TextSpan(text: "Bonjour,\n"),
                  const TextSpan(text: "Je suis RANDRIANASOLO Luciano\n"),
                  TextSpan(
                    text: "Développeur web et mobile",
                    style: TextStyle(color: CustomColor.yellowPrimary),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnimatedButtons(double screenWidth) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - value)),
            child: Wrap(
              spacing: 16,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              children: [
                _buildAnimatedButton(
                  label: "Discutons",
                  icon: FontAwesomeIcons.whatsapp,
                  onPressed: _openWhatsApp,
                  isPrimary: true,
                  screenWidth: screenWidth,
                ),
                if (screenWidth >= 600.0) const SizedBox(width: 20),
                _buildAnimatedButton(
                  label: "Mon CV",
                  icon: FontAwesomeIcons.download,
                  onPressed: downloadCV,
                  isPrimary: false,
                  screenWidth: screenWidth,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnimatedButton({
    required String label,
    required IconData icon,
    required VoidCallback onPressed,
    required bool isPrimary,
    required double screenWidth,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 1.0, end: 1.0),
        duration: const Duration(milliseconds: 200),
        builder: (context, scale, child) {
          return Transform.scale(
            scale: scale,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              child: isPrimary
                  ? ElevatedButton(
                      onPressed: onPressed,
                      style:
                          ElevatedButton.styleFrom(
                            backgroundColor: CustomColor.yellowPrimary,
                            padding: EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: screenWidth >= 600.0 ? 18 : 10,
                            ),
                            elevation: 5,
                            shadowColor: CustomColor.yellowPrimary.withOpacity(
                              0.5,
                            ),
                          ).copyWith(
                            overlayColor: WidgetStateProperty.all(
                              Colors.white.withOpacity(0.1),
                            ),
                          ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            label,
                            style: AppTextStyle.withColor(
                              AppTextStyle.bodyLarge,
                              Colors.white,
                            ),
                          ),
                          const SizedBox(width: 12),
                          FaIcon(icon, color: Colors.white, size: 22),
                        ],
                      ),
                    )
                  : OutlinedButton(
                      onPressed: onPressed,
                      style:
                          OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: Colors.white,
                              width: 2,
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: screenWidth >= 600.0 ? 18 : 10,
                            ),
                          ).copyWith(
                            overlayColor: WidgetStateProperty.all(
                              Colors.white.withOpacity(0.1),
                            ),
                          ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            label,
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(width: 12),
                          FaIcon(icon, color: Colors.white, size: 22),
                        ],
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}
