import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:portfolio_flutter/constants/colors.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Impossible d'ouvrir $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
      // color: Colors.black,
      child: Column(
        children: [

          const SizedBox(height: 20),

          Wrap(
            alignment: WrapAlignment.center,
            spacing: 25,
            runSpacing: 15,
            children: [
              _socialIcon(
                icon: FontAwesomeIcons.facebook,
                color: Colors.blue,
                url: "https://www.facebook.com/luciano.esmeraldo.10",
              ),
              _socialIcon(
                icon: FontAwesomeIcons.whatsapp,
                color: Colors.green,
                url: "https://wa.me/261348172865",
              ),
              _socialIcon(
                icon: FontAwesomeIcons.github,
                color: Colors.black,
                url: "https://github.com/luciano2729",
              ),
            ],
          ),

          const SizedBox(height: 25),

          Text(
            "© ${DateTime.now().year} Luciano RANDRIANASOLO - Tous droits réservés",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 12 : 14,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _socialIcon({
    required IconData icon,
    required Color color,
    required String url,
  }) {
    return InkWell(
      onTap: () => _launchURL(url),
      borderRadius: BorderRadius.circular(50),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
            )
          ],
        ),
        child: FaIcon(
          icon,
          color: color,
          size: 22,
        ),
      ),
    );
  }
}
