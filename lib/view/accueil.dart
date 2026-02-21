import 'package:flutter/material.dart';
import 'package:portfolio_flutter/utils/app_textstyles.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Accueil extends StatelessWidget {
  const Accueil({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWeb = width > 900;

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isWeb ? 250 : 24,
            vertical: 60,
          ),
          child: isWeb
              // Version Web : Row
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Texte + boutons
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "RANDRIANASOLO Luciano",
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.green[600],
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            "Développeur web et mobile",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            "Besoin d’une application web ou mobile sur mesure ? Discutons de votre projet !",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 30),
                          Wrap(
                            spacing: 16,
                            runSpacing: 16,
                            children: [
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors
                                      .green[600], // Le vert officiel WhatsApp
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 16,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "Discutons sur whatsApp",
                                      style: AppTextStyle.withColor(
                                        AppTextStyle.bodyLarge,
                                        Colors.white,
                                      ),
                                    ),
                                    // const SizedBox(width: 12),
                                    // const FaIcon(
                                    //   FontAwesomeIcons.whatsapp,
                                    //   color: Colors.white,
                                    //   size: 22,
                                    // ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 40),

                    // Image / Avatar
                    Expanded(
                      flex: 1,
                      child: Center(
                        child: Stack(
                          children: [
                            // Fond coloré décoratif
                            Positioned(
                              top: 0,
                              left: 20,
                              child: Container(
                                width: 120,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.circular(40),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 20,
                              right: 0,
                              child: Container(
                                width: 150,
                                height: 180,
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(40),
                                ),
                              ),
                            ),
                            // Avatar
                            CircleAvatar(
                              radius: 120,
                              backgroundImage: AssetImage(
                                "assets/images/profile.jpg",
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(width: 40),

                    // Valeurs
                  ],
                )
              // Version Mobile : Column
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: AssetImage(
                          "assets/images/profile.jpg",
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Nom et prénoms
                    Text(
                      "RANDRIANASOLO Luciano",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[600],
                      ),
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 10),
                    // Titre
                    Text(
                      "Développeur web et mobile",
                      style: AppTextStyle.withColor(
                        AppTextStyle.bodyMedium,
                        Colors.white70,
                      ),
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 10),
                    // Description
                    Text(
                      "Besoin d’une application web ou mobile sur mesure ? Discutons de votre projet !",
                      style: AppTextStyle.withColor(
                        AppTextStyle.bodyMedium,
                        Colors.white70,
                      ),
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 20),
                    // Boutons
                    Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      alignment: WrapAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.green[600], // Le vert officiel WhatsApp
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Discutons",
                                style: AppTextStyle.withColor(
                                  AppTextStyle.bodyLarge,
                                  Colors.white,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const FaIcon(
                                FontAwesomeIcons.whatsapp,
                                color: Colors.white,
                                size: 22,
                              ),
                            ],
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.white),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                          ),
                          child: const Text(
                            "Télécharger mon CV",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),

                    // Valeurs
                    const SizedBox(height: 100),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons
                                        .lightbulb_outline, 
                                    color: Colors.green[600],
                                    size: 20,
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ), 
                                  Text(
                                    "Curiosité",
                                    style: AppTextStyle.withColor(
                                      AppTextStyle.h3,
                                      Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "Transformer les défis en innovations.",
                                style: AppTextStyle.withColor(
                                  AppTextStyle.bodySmall,
                                  Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 25,), 
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.favorite_border,
                                    color: Colors.green[600],
                                    size: 20, 
                                  ),
                                  const SizedBox(width: 8,), 
                                  Text(
                                    "Empathie",
                                    style: AppTextStyle.withColor(
                                      AppTextStyle.h3,
                                      Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "Concevoir des interfaces centrées sur l'utilisateur.",
                                style: AppTextStyle.withColor(
                                  AppTextStyle.bodySmall,
                                  Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 40),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.auto_awesome, 
                                    color: Colors.green[600],
                                    size: 20,
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ), 
                                  Text(
                                    "Excellence",
                                    style: AppTextStyle.withColor(
                                      AppTextStyle.h3,
                                      Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "Code propre, performant et durable.",
                                style: AppTextStyle.withColor(
                                  AppTextStyle.bodySmall,
                                  Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 25,), 
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.architecture,
                                    color: Colors.green[600],
                                    size: 20, 
                                  ),
                                  const SizedBox(width: 8,), 
                                  Text(
                                    "Pragmatisme",
                                    style: AppTextStyle.withColor(
                                      AppTextStyle.h3,
                                      Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "Développer des solutions simples et robustes. Éviter la complexité inutile.",
                                style: AppTextStyle.withColor(
                                  AppTextStyle.bodySmall,
                                  Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
        ),
      ),
      backgroundColor: const Color(0xFF0A0F1E), // Fond sombre comme sur l'image
    );
  }
}