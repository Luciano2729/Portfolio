class Project {
  final String title;
  final String description;
  final String image;
  final List<String> technologies;
  final String? githubLink;
  final String? demoLink;

  Project({
    required this.title,
    required this.description,
    required this.image,
    required this.technologies,
    this.githubLink,
    this.demoLink,
  });
}

List<Project> projects = [
  Project(
    title: "I-KAONTY (Fullstack)",
    description:
        "I-KAONTY est une application web de gestion de comptabilité de base pour les TPE et PME. Elle offre des fonctionnalités telles que la gestion du journal comptable, la consultation de la balance générale ainsi que la génération de rapports financiers.",
    image: "assets/images/ikaonty/ikaonty1.png",
    technologies: ['ReactJs', 'Laravel', 'MySQL'],
  ),

  Project(
    title: "ASK'PRO (Backend)",
    description:
        "ASK'PRO est une plateforme en ligne permettant aux utilisateurs de réserver des rendez-vous avec des entités ou des individus fournissant des services ou des produits spécifiques.",
    image: "assets/images/askpro/askpro1.png",
    technologies: ['ReactJs', 'Laravel', 'MySQL'],
  ),

  Project(
    title: "POK (Frontend)",
    description:
        "POK est une application mobile de gestion optimisée des essais cliniques. Outils organisationnels dédiés à l'amélioration de la coordination et de la prise en charge des participants aux projets de recherche, notamment la recherche clinique décentralisée.",
    image: "assets/images/pok/pok.png",
    technologies: ['Flutter', 'ExpressJs', 'MongoDB'],
  ),

  Project(
    title: "TONONKIRA (Fullstack)",
    description:
        "TONONKIRA est une application mobile destinée aux chorales, permettant de consulter un répertoire de chansons par volume avec paroles et solfa. Elle fonctionne offline pour faciliter les répétitions et la préparation des concerts.",
    image: "assets/images/tononkira/tononkira.jpeg",
    technologies: ['Flutter', 'SQLITE', 'Firebase'],
  ),

  Project(
    title: "ANTSIKA TOUR (Backend)",
    description:
        "ANTSIKA TOUR est une plateforme touristique qui permet de découvrir et de réserver facilement des destinations. Elle offre aux utilisateurs un accès rapide aux informations sur les sites, les activités et les hébergements pour planifier leur voyage en toute simplicité.",
    image: "assets/images/antsikatour/antsikatour.png",
    technologies: ['ReactJs', 'Laravel', 'MySQL'],
  ),

  Project(
    title: "PORTFOLIO (Frontend & Designer)",
    description:
        "PORTFOLIO est une application web conçue pour présenter mes projets et mes compétences techniques. Elle permet de découvrir mes réalisations, d'explorer mes expériences et de me contacter facilement pour des opportunités professionnelles.",
    image: "assets/images/portfolio/portfolio.png",
    technologies: ['Flutter'],
  ),

  Project(
    title: "DELIVERY (Fullstack)",
    description:
        "DELIVERY est une application web pour la gestion des stocks des produits et des équipements médicaux. Elle permet de suivre les niveaux de stock, de gérer les commandes et d'assurer une disponibilité optimale des ressources médicales.",
    image: "assets/images/delivery/delivery.jpeg",
    technologies: ['ReactJs', 'Laravel', 'MySQL'],
  ),
];