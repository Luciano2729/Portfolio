import 'package:flutter/material.dart';
import 'package:portfolio_flutter/constants/colors.dart';
import 'package:portfolio_flutter/pages/home_page.dart';
import 'package:portfolio_flutter/utils/projects.dart';
import 'package:portfolio_flutter/widgets/drawer_mobile.dart';
import 'package:portfolio_flutter/widgets/footer.dart';
import 'package:portfolio_flutter/widgets/header_desktop.dart';
import 'package:portfolio_flutter/widgets/header_mobile.dart';
import 'package:portfolio_flutter/widgets/main.dart';
import 'package:portfolio_flutter/widgets/project_card.dart';
import 'package:portfolio_flutter/widgets/quality.dart';
import 'package:portfolio_flutter/widgets/skills.dart';
import 'package:portfolio_flutter/widgets/todo.dart';

class AproposPage extends StatefulWidget {
  const AproposPage({super.key});

  @override
  State<AproposPage> createState() => _AproposPageState();
}

class _AproposPageState extends State<AproposPage> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          key: scaffoldKey,
          backgroundColor: CustomColor.scaffoldBg,
          endDrawer: const DrawerMobile(),
          body: ListView(
            scrollDirection: Axis.vertical,
            children: [
              // MAIN
              // if (constraints.maxWidth >= 1200.0)
              //   const HeaderDesktop()
              // else
              //   const SizedBox(height: 60),
              const Main(),

              // To do
              // const Todo(),

              // Qualité
              // const Quality(),

              // SKILLS
              const Skills(),

              // PROJECTS
              Container(
                width: screenWidth,
                padding: screenWidth < 600.0
                    ? const EdgeInsets.fromLTRB(25, 60, 25, 60)
                    : const EdgeInsets.fromLTRB(50, 80, 50, 80),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                        "Mes réalisations",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: CustomColor.yellowPrimary,
                          height: 1.2,
                        ),
                      ),

                    const SizedBox(height: 30),

                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1400),
                      child: Wrap(
                        spacing: 50,
                        runSpacing: 50,
                        children: projects
                            .map((project) => ProjectCard(project: project))
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),

              // FOOTER
              const Footer(),
              
            ],
          ),

          bottomNavigationBar: BottomNavigationBar(
            currentIndex: 1, // l'index sélectionné (important pour la couleur)
            selectedItemColor: CustomColor.yellowPrimary, // couleur icône + label sélectionné
            unselectedItemColor:
                Colors.grey, // couleur icône + label non sélectionné
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
            unselectedLabelStyle: const TextStyle(fontSize: 13),
            onTap: (index) {
              if (index == 0) {
                // Accueil
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              } else if (index == 1) {
                // A propos
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const AproposPage()),
                );
              }
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "A propos",
              ),
            ],
          ),

          // floatingActionButtonLocation: FloatingActionButtonLocation.centerTop,
        );
      },
    );
  }
}
