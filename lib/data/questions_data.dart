import 'package:quiz_royale/models/question.dart';

class QuestionsData {
  static const List<Map<String, dynamic>> _raw = [
    // ===== CULTURE GÉNÉRALE (16 questions) =====
    // Facile
    {'id': 'cg1', 'type': 'flash', 'cat': 'Culture générale', 'diff': 'Facile', 'q': 'Combien y a-t-il de continents ?', 'a': '7', 'w': ['5', '6', '8'], 'pts': 5, 'time': 5, 'exp': '7 continents : Afrique, Antarctique, Asie, Europe, Amérique du Nord, Océanie, Amérique du Sud.'},
    {'id': 'cg2', 'type': 'flash', 'cat': 'Culture générale', 'diff': 'Facile', 'q': 'Quel est le symbole chimique de l\'or ?', 'a': 'Au', 'w': ['Ag', 'Fe', 'Or'], 'pts': 5, 'time': 5, 'exp': 'Du latin "Aurum".'},
    {'id': 'cg3', 'type': 'multiple', 'cat': 'Culture générale', 'diff': 'Facile', 'q': 'Combien de dents un adulte a-t-il normalement ?', 'a': '32', 'w': ['28', '30', '34'], 'pts': 10, 'time': 10, 'exp': 'Un adulte a 32 dents incluant les dents de sagesse.'},
    {'id': 'cg4', 'type': 'true_false', 'cat': 'Culture générale', 'diff': 'Facile', 'q': 'Le Soleil est une étoile.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    // Moyen
    {'id': 'cg5', 'type': 'multiple', 'cat': 'Culture générale', 'diff': 'Moyen', 'q': 'Quelle est la capitale du Canada ?', 'a': 'Ottawa', 'w': ['Toronto', 'Montréal', 'Vancouver'], 'pts': 10, 'time': 10, 'exp': 'Ottawa est la capitale fédérale du Canada.'},
    {'id': 'cg6', 'type': 'flash', 'cat': 'Culture générale', 'diff': 'Moyen', 'q': 'Combien de côtés a un hexagone ?', 'a': '6', 'w': ['5', '7', '8'], 'pts': 5, 'time': 4},
    {'id': 'cg7', 'type': 'multiple', 'cat': 'Culture générale', 'diff': 'Moyen', 'q': 'Qui a peint la Joconde ?', 'a': 'Léonard de Vinci', 'w': ['Michel-Ange', 'Raphaël', 'Van Gogh'], 'pts': 10, 'time': 8, 'exp': 'Peinte entre 1503 et 1519.'},
    {'id': 'cg8', 'type': 'true_false', 'cat': 'Culture générale', 'diff': 'Moyen', 'q': 'Le Mont Blanc est le plus haut sommet d\'Europe.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    // Difficile
    {'id': 'cg9', 'type': 'multiple', 'cat': 'Culture générale', 'diff': 'Difficile', 'q': 'Quel est le plus long fleuve du monde ?', 'a': 'L\'Amazone', 'w': ['Le Nil', 'Le Mississippi', 'Le Yangtsé'], 'pts': 15, 'time': 12, 'exp': 'L\'Amazone mesure environ 7 062 km.'},
    {'id': 'cg10', 'type': 'multiple', 'cat': 'Culture générale', 'diff': 'Difficile', 'q': 'En quelle année l\'homme a-t-il marché sur la Lune ?', 'a': '1969', 'w': ['1967', '1971', '1972'], 'pts': 15, 'time': 10},
    {'id': 'cg11', 'type': 'flash', 'cat': 'Culture générale', 'diff': 'Difficile', 'q': 'Quel est l\'os le plus long du corps humain ?', 'a': 'Fémur', 'w': ['Tibia', 'Humérus', 'Colonne'], 'pts': 5, 'time': 4},
    // Expert
    {'id': 'cg12', 'type': 'multiple', 'cat': 'Culture générale', 'diff': 'Expert', 'q': 'Quel est le nombre approximatif de galaxies dans l\'univers observable ?', 'a': '2000 milliards', 'w': ['200 millions', '20 milliards', '2 billions'], 'pts': 20, 'time': 15, 'exp': 'Environ 2 000 milliards de galaxies.'},
    {'id': 'cg13', 'type': 'true_false', 'cat': 'Culture générale', 'diff': 'Expert', 'q': 'Le venin du serpent Taipan du désert est le plus toxique au monde.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'cg14', 'type': 'multiple', 'cat': 'Culture générale', 'diff': 'Expert', 'q': 'Qui a découvert la pénicilline ?', 'a': 'Alexander Fleming', 'w': ['Louis Pasteur', 'Joseph Lister', 'Robert Koch'], 'pts': 20, 'time': 12},
    {'id': 'cg15', 'type': 'flash', 'cat': 'Culture générale', 'diff': 'Expert', 'q': 'Quel pays possède le plus de fuseaux horaires ?', 'a': 'France', 'w': ['Russie', 'États-Unis', 'Chine'], 'pts': 5, 'time': 4},
    {'id': 'cg16', 'type': 'multiple', 'cat': 'Culture générale', 'diff': 'Moyen', 'q': 'Quel est le plus grand océan du monde ?', 'a': 'Pacifique', 'w': ['Atlantique', 'Indien', 'Arctique'], 'pts': 10, 'time': 8},

    // ===== SPORT (15 questions) =====
    {'id': 'sp1', 'type': 'multiple', 'cat': 'Sport', 'diff': 'Facile', 'q': 'Combien de joueurs dans une équipe de football sur le terrain ?', 'a': '11', 'w': ['9', '10', '12'], 'pts': 10, 'time': 8},
    {'id': 'sp2', 'type': 'flash', 'cat': 'Sport', 'diff': 'Facile', 'q': 'Quel sport se joue avec un volant ?', 'a': 'Badminton', 'w': ['Tennis', 'Squash', 'Pelote'], 'pts': 5, 'time': 5},
    {'id': 'sp3', 'type': 'true_false', 'cat': 'Sport', 'diff': 'Facile', 'q': 'Le basketball a été inventé par James Naismith.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'sp4', 'type': 'multiple', 'cat': 'Sport', 'diff': 'Moyen', 'q': 'Quel pays a remporté la Coupe du Monde de la FIFA en 2018 ?', 'a': 'France', 'w': ['Brésil', 'Allemagne', 'Argentine'], 'pts': 10, 'time': 10},
    {'id': 'sp5', 'type': 'multiple', 'cat': 'Sport', 'diff': 'Moyen', 'q': 'Combien de Grands Chelems Roger Federer a-t-il remportés ?', 'a': '20', 'w': ['18', '22', '24'], 'pts': 10, 'time': 10},
    {'id': 'sp6', 'type': 'flash', 'cat': 'Sport', 'diff': 'Moyen', 'q': 'Quel pays a inventé le judo ?', 'a': 'Japon', 'w': ['Chine', 'Corée', 'Russie'], 'pts': 5, 'time': 4},
    {'id': 'sp7', 'type': 'multiple', 'cat': 'Sport', 'diff': 'Moyen', 'q': 'Quel joueur de basket est surnommé "King James" ?', 'a': 'LeBron James', 'w': ['Michael Jordan', 'Kobe Bryant', 'Stephen Curry'], 'pts': 10, 'time': 8},
    {'id': 'sp8', 'type': 'multiple', 'cat': 'Sport', 'diff': 'Difficile', 'q': 'En quelle année les Jeux Olympiques modernes ont-ils été créés ?', 'a': '1896', 'w': ['1900', '1892', '1904'], 'pts': 15, 'time': 10, 'exp': 'Pierre de Coubertin a fondé les JO modernes en 1896 à Athènes.'},
    {'id': 'sp9', 'type': 'flash', 'cat': 'Sport', 'diff': 'Difficile', 'q': 'Quel est le record du monde du 100 mètres (Usain Bolt) ?', 'a': '9.58s', 'w': ['9.63s', '9.72s', '9.79s'], 'pts': 10, 'time': 5},
    {'id': 'sp10', 'type': 'true_false', 'cat': 'Sport', 'diff': 'Difficile', 'q': 'Le Tour de France a été créé en 1903.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'sp11', 'type': 'multiple', 'cat': 'Sport', 'diff': 'Expert', 'q': 'Quel pays a le plus de médailles d\'or aux JO d\'été ?', 'a': 'États-Unis', 'w': ['Chine', 'Russie', 'Allemagne'], 'pts': 20, 'time': 15},
    {'id': 'sp12', 'type': 'multiple', 'cat': 'Sport', 'diff': 'Expert', 'q': 'Qui a gagné le Ballon d\'Or 2022 ?', 'a': 'Karim Benzema', 'w': ['Lionel Messi', 'Kylian Mbappé', 'Robert Lewandowski'], 'pts': 20, 'time': 12},
    {'id': 'sp13', 'type': 'flash', 'cat': 'Sport', 'diff': 'Facile', 'q': 'De quelle couleur est le carton pour une expulsion au foot ?', 'a': 'Rouge', 'w': ['Jaune', 'Bleu', 'Blanc'], 'pts': 5, 'time': 4},
    {'id': 'sp14', 'type': 'multiple', 'cat': 'Sport', 'diff': 'Difficile', 'q': 'Combien de sets pour gagner un match de tennis masculin en Grand Chelem ?', 'a': '3', 'w': ['2', '4', '5'], 'pts': 15, 'time': 10},
    {'id': 'sp15', 'type': 'true_false', 'cat': 'Sport', 'diff': 'Expert', 'q': 'Le marathon fait 42,195 km.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},

    // ===== GÉOGRAPHIE (15 questions) =====
    {'id': 'geo1', 'type': 'multiple', 'cat': 'Géographie', 'diff': 'Facile', 'q': 'Quelle est la capitale du Sénégal ?', 'a': 'Dakar', 'w': ['Bamako', 'Abidjan', 'Ouagadougou'], 'pts': 10, 'time': 8},
    {'id': 'geo2', 'type': 'flash', 'cat': 'Géographie', 'diff': 'Facile', 'q': 'Quel est le plus grand désert du monde ?', 'a': 'Antarctique', 'w': ['Sahara', 'Gobi', 'Kalahari'], 'pts': 5, 'time': 5},
    {'id': 'geo3', 'type': 'multiple', 'cat': 'Géographie', 'diff': 'Facile', 'q': 'Quel pays a la plus grande superficie ?', 'a': 'Russie', 'w': ['Canada', 'Chine', 'États-Unis'], 'pts': 10, 'time': 8},
    {'id': 'geo4', 'type': 'true_false', 'cat': 'Géographie', 'diff': 'Moyen', 'q': 'L\'Australie est plus grande que le Brésil.', 'a': 'Faux', 'w': ['Vrai'], 'pts': 5, 'time': 5},
    {'id': 'geo5', 'type': 'multiple', 'cat': 'Géographie', 'diff': 'Moyen', 'q': 'Quelle est la capitale de l\'Australie ?', 'a': 'Canberra', 'w': ['Sydney', 'Melbourne', 'Brisbane'], 'pts': 10, 'time': 10},
    {'id': 'geo6', 'type': 'flash', 'cat': 'Géographie', 'diff': 'Moyen', 'q': 'Combien de pays compte l\'Afrique ?', 'a': '54', 'w': ['48', '52', '56'], 'pts': 5, 'time': 5},
    {'id': 'geo7', 'type': 'multiple', 'cat': 'Géographie', 'diff': 'Difficile', 'q': 'Quelle est la plus petite capitale du monde ?', 'a': 'Vatican', 'w': ['Monaco', 'Nauru', 'San Marin'], 'pts': 15, 'time': 10},
    {'id': 'geo8', 'type': 'multiple', 'cat': 'Géographie', 'diff': 'Difficile', 'q': 'Quel fleuve traverse Paris ?', 'a': 'La Seine', 'w': ['Le Rhône', 'La Loire', 'La Garonne'], 'pts': 15, 'time': 8},
    {'id': 'geo9', 'type': 'flash', 'cat': 'Géographie', 'diff': 'Difficile', 'q': 'Quel détroit sépare l\'Europe de l\'Afrique ?', 'a': 'Gibraltar', 'w': ['Bosphore', 'Dardanelles', 'Malacca'], 'pts': 5, 'time': 4},
    {'id': 'geo10', 'type': 'multiple', 'cat': 'Géographie', 'diff': 'Expert', 'q': 'Quel est le point le plus bas de la Terre ?', 'a': 'Mer Morte', 'w': ['Fosse des Mariannes', 'Lac Assal', 'Vallée de la Mort'], 'pts': 20, 'time': 12},
    {'id': 'geo11', 'type': 'true_false', 'cat': 'Géographie', 'diff': 'Expert', 'q': 'La Russie possède 11 fuseaux horaires.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'geo12', 'type': 'multiple', 'cat': 'Géographie', 'diff': 'Facile', 'q': 'Quel est le pays le plus peuplé du monde ?', 'a': 'Inde', 'w': ['Chine', 'États-Unis', 'Indonésie'], 'pts': 10, 'time': 8},
    {'id': 'geo13', 'type': 'flash', 'cat': 'Géographie', 'diff': 'Moyen', 'q': 'Quelle montagne est la plus haute du monde ?', 'a': 'Everest', 'w': ['K2', 'Kangchenjunga', 'Lhotse'], 'pts': 5, 'time': 4},
    {'id': 'geo14', 'type': 'multiple', 'cat': 'Géographie', 'diff': 'Difficile', 'q': 'Quel pays d\'Amérique du Sud n\'a pas d\'accès à la mer ?', 'a': 'Paraguay', 'w': ['Bolivie', 'Pérou', 'Équateur'], 'pts': 15, 'time': 12},
    {'id': 'geo15', 'type': 'true_false', 'cat': 'Géographie', 'diff': 'Expert', 'q': 'Le lac Baïkal est le lac le plus profond du monde.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},

    // ===== SCIENCES (15 questions) =====
    {'id': 'sc1', 'type': 'multiple', 'cat': 'Sciences', 'diff': 'Facile', 'q': 'Quelle planète est la plus proche du Soleil ?', 'a': 'Mercure', 'w': ['Vénus', 'Terre', 'Mars'], 'pts': 10, 'time': 8},
    {'id': 'sc2', 'type': 'multiple', 'cat': 'Sciences', 'diff': 'Facile', 'q': 'L\'eau bout à quelle température en degrés Celsius ?', 'a': '100', 'w': ['90', '110', '120'], 'pts': 10, 'time': 5},
    {'id': 'sc3', 'type': 'true_false', 'cat': 'Sciences', 'diff': 'Facile', 'q': 'La Terre tourne autour du Soleil.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'sc4', 'type': 'multiple', 'cat': 'Sciences', 'diff': 'Moyen', 'q': 'Combien d\'os compose le corps humain adulte ?', 'a': '206', 'w': ['186', '226', '246'], 'pts': 10, 'time': 10},
    {'id': 'sc5', 'type': 'flash', 'cat': 'Sciences', 'diff': 'Moyen', 'q': 'Quel gaz les plantes absorbent-elles ?', 'a': 'CO2', 'w': ['O2', 'N2', 'H2'], 'pts': 5, 'time': 4},
    {'id': 'sc6', 'type': 'multiple', 'cat': 'Sciences', 'diff': 'Moyen', 'q': 'Quel est l\'animal terrestre le plus rapide ?', 'a': 'Guépard', 'w': ['Lion', 'Antilope', 'Cheval'], 'pts': 10, 'time': 8},
    {'id': 'sc7', 'type': 'true_false', 'cat': 'Sciences', 'diff': 'Difficile', 'q': 'L\'ADN a une structure en double hélice.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'sc8', 'type': 'multiple', 'cat': 'Sciences', 'diff': 'Difficile', 'q': 'Quel élément chimique est le plus abondant dans l\'univers ?', 'a': 'Hydrogène', 'w': ['Hélium', 'Oxygène', 'Carbone'], 'pts': 15, 'time': 10},
    {'id': 'sc9', 'type': 'multiple', 'cat': 'Sciences', 'diff': 'Difficile', 'q': 'Qui a proposé la théorie de la relativité générale ?', 'a': 'Einstein', 'w': ['Newton', 'Galilée', 'Hawking'], 'pts': 15, 'time': 8},
    {'id': 'sc10', 'type': 'multiple', 'cat': 'Sciences', 'diff': 'Expert', 'q': 'Quelle particule est responsable de la masse ?', 'a': 'Boson de Higgs', 'w': ['Quark', 'Lepton', 'Photon'], 'pts': 20, 'time': 15, 'exp': 'Découvert au CERN en 2012.'},
    {'id': 'sc11', 'type': 'flash', 'cat': 'Sciences', 'diff': 'Expert', 'q': 'Quel est le pH de l\'eau pure ?', 'a': '7', 'w': ['6', '8', '5'], 'pts': 5, 'time': 4},
    {'id': 'sc12', 'type': 'true_false', 'cat': 'Sciences', 'diff': 'Expert', 'q': 'Un trou noir peut émettre de la lumière.', 'a': 'Faux', 'w': ['Vrai'], 'pts': 5, 'time': 5},
    {'id': 'sc13', 'type': 'multiple', 'cat': 'Sciences', 'diff': 'Moyen', 'q': 'Combien de chromosomes possède l\'humain ?', 'a': '46', 'w': ['44', '48', '42'], 'pts': 10, 'time': 8},
    {'id': 'sc14', 'type': 'flash', 'cat': 'Sciences', 'diff': 'Difficile', 'q': 'Quel est l\'organe le plus lourd du corps humain ?', 'a': 'Peau', 'w': ['Foie', 'Cerveau', 'Cœur'], 'pts': 5, 'time': 4},
    {'id': 'sc15', 'type': 'multiple', 'cat': 'Sciences', 'diff': 'Facile', 'q': 'Quel gaz compose majoritairement l\'air ?', 'a': 'Azote', 'w': ['Oxygène', 'CO2', 'Argon'], 'pts': 10, 'time': 8},

    // ===== HISTOIRE (15 questions) =====
    {'id': 'hi1', 'type': 'true_false', 'cat': 'Histoire', 'diff': 'Facile', 'q': 'La Tour Eiffel a été construite en 1889.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'hi2', 'type': 'true_false', 'cat': 'Histoire', 'diff': 'Facile', 'q': 'Napoléon Bonaparte est né en Corse.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'hi3', 'type': 'multiple', 'cat': 'Histoire', 'diff': 'Facile', 'q': 'Qui a été le premier président des États-Unis ?', 'a': 'George Washington', 'w': ['Thomas Jefferson', 'Abraham Lincoln', 'John Adams'], 'pts': 10, 'time': 8},
    {'id': 'hi4', 'type': 'multiple', 'cat': 'Histoire', 'diff': 'Moyen', 'q': 'En quelle année la Révolution française a-t-elle commencé ?', 'a': '1789', 'w': ['1776', '1799', '1804'], 'pts': 10, 'time': 8},
    {'id': 'hi5', 'type': 'flash', 'cat': 'Histoire', 'diff': 'Moyen', 'q': 'Quel empereur romain a construit le Colisée ?', 'a': 'Vespasien', 'w': ['César', 'Néron', 'Auguste'], 'pts': 5, 'time': 5},
    {'id': 'hi6', 'type': 'multiple', 'cat': 'Histoire', 'diff': 'Moyen', 'q': 'Qui a été le premier homme dans l\'espace ?', 'a': 'Youri Gagarine', 'w': ['Neil Armstrong', 'John Glenn', 'Valentina Terechkova'], 'pts': 10, 'time': 8},
    {'id': 'hi7', 'type': 'multiple', 'cat': 'Histoire', 'diff': 'Difficile', 'q': 'Quel traité a mis fin à la Première Guerre mondiale ?', 'a': 'Traité de Versailles', 'w': ['Traité de Paris', 'Traité de Vienne', 'Traité de Rome'], 'pts': 15, 'time': 10},
    {'id': 'hi8', 'type': 'true_false', 'cat': 'Histoire', 'diff': 'Difficile', 'q': 'La Muraille de Chine est visible depuis l\'espace.', 'a': 'Faux', 'w': ['Vrai'], 'pts': 5, 'time': 5},
    {'id': 'hi9', 'type': 'multiple', 'cat': 'Histoire', 'diff': 'Difficile', 'q': 'Qui a découvert l\'Amérique en 1492 ?', 'a': 'Christophe Colomb', 'w': ['Vasco de Gama', 'Amerigo Vespucci', 'Ferdinand Magellan'], 'pts': 15, 'time': 8},
    {'id': 'hi10', 'type': 'multiple', 'cat': 'Histoire', 'diff': 'Expert', 'q': 'Quelle civilisation a inventé l\'écriture cunéiforme ?', 'a': 'Les Sumériens', 'w': ['Les Égyptiens', 'Les Grecs', 'Les Romains'], 'pts': 20, 'time': 12},
    {'id': 'hi11', 'type': 'flash', 'cat': 'Histoire', 'diff': 'Expert', 'q': 'Qui était le pharaon de l\'Exode ?', 'a': 'Ramsès II', 'w': ['Akhenaton', 'Toutânkhamon', 'Cléopâtre'], 'pts': 5, 'time': 5},
    {'id': 'hi12', 'type': 'multiple', 'cat': 'Histoire', 'diff': 'Facile', 'q': 'Quel événement a débuté le 14 juillet 1789 ?', 'a': 'Prise de la Bastille', 'w': ['Exécution de Louis XVI', 'Déclaration des droits', 'Couronnement de Napoléon'], 'pts': 10, 'time': 8},
    {'id': 'hi13', 'type': 'true_false', 'cat': 'Histoire', 'diff': 'Moyen', 'q': 'L\'Empire romain s\'est effondré en 476 après J.-C.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'hi14', 'type': 'multiple', 'cat': 'Histoire', 'diff': 'Difficile', 'q': 'Quel pays a été le premier à donner le droit de vote aux femmes ?', 'a': 'Nouvelle-Zélande', 'w': ['France', 'États-Unis', 'Royaume-Uni'], 'pts': 15, 'time': 12, 'exp': 'La Nouvelle-Zélande en 1893.'},
    {'id': 'hi15', 'type': 'flash', 'cat': 'Histoire', 'diff': 'Moyen', 'q': 'Combien de pyramides principales y a-t-il à Gizeh ?', 'a': '3', 'w': ['2', '4', '5'], 'pts': 5, 'time': 4},

    // ===== MATHÉMATIQUES (10 questions) =====
    {'id': 'ma1', 'type': 'flash', 'cat': 'Mathématiques', 'diff': 'Facile', 'q': 'Combien font 8 × 7 ?', 'a': '56', 'w': ['48', '64', '72'], 'pts': 5, 'time': 5},
    {'id': 'ma2', 'type': 'multiple', 'cat': 'Mathématiques', 'diff': 'Facile', 'q': 'Combien de degrés dans un triangle ?', 'a': '180', 'w': ['90', '270', '360'], 'pts': 10, 'time': 8},
    {'id': 'ma3', 'type': 'true_false', 'cat': 'Mathématiques', 'diff': 'Facile', 'q': '0 est un nombre pair.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'ma4', 'type': 'flash', 'cat': 'Mathématiques', 'diff': 'Moyen', 'q': 'Quelle est la racine carrée de 144 ?', 'a': '12', 'w': ['10', '14', '16'], 'pts': 5, 'time': 5},
    {'id': 'ma5', 'type': 'multiple', 'cat': 'Mathématiques', 'diff': 'Moyen', 'q': 'Combien de côtés a un dodécagone ?', 'a': '12', 'w': ['10', '14', '16'], 'pts': 10, 'time': 10},
    {'id': 'ma6', 'type': 'multiple', 'cat': 'Mathématiques', 'diff': 'Moyen', 'q': 'Quelle est la valeur de Pi (arrondi à 2 décimales) ?', 'a': '3.14', 'w': ['3.16', '3.12', '3.18'], 'pts': 10, 'time': 8},
    {'id': 'ma7', 'type': 'multiple', 'cat': 'Mathématiques', 'diff': 'Difficile', 'q': 'Combien de secondes dans une journée ?', 'a': '86400', 'w': ['3600', '43200', '72000'], 'pts': 15, 'time': 10},
    {'id': 'ma8', 'type': 'flash', 'cat': 'Mathématiques', 'diff': 'Difficile', 'q': 'Quel nombre est le nombre d\'or (Phi) ?', 'a': '1.618', 'w': ['1.414', '2.718', '3.142'], 'pts': 5, 'time': 5},
    {'id': 'ma9', 'type': 'multiple', 'cat': 'Mathématiques', 'diff': 'Expert', 'q': 'Quelle est la dérivée de x² ?', 'a': '2x', 'w': ['x', 'x²', '2'], 'pts': 20, 'time': 12},
    {'id': 'ma10', 'type': 'true_false', 'cat': 'Mathématiques', 'diff': 'Expert', 'q': 'Un nombre premier ne peut être divisible que par 1 et lui-même.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},

    // ===== FRANÇAIS / LANGUE (10 questions) =====
    {'id': 'fr1', 'type': 'multiple', 'cat': 'Français', 'diff': 'Facile', 'q': 'Quel est le pluriel de "cheval" ?', 'a': 'Chevaux', 'w': ['Chevals', 'Chevas', 'Chevaus'], 'pts': 10, 'time': 8},
    {'id': 'fr2', 'type': 'flash', 'cat': 'Français', 'diff': 'Facile', 'q': 'Combien de lettres compte l\'alphabet français ?', 'a': '26', 'w': ['24', '28', '30'], 'pts': 5, 'time': 5},
    {'id': 'fr3', 'type': 'true_false', 'cat': 'Français', 'diff': 'Facile', 'q': '"Bon appétit" se termine par un "t" muet.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'fr4', 'type': 'multiple', 'cat': 'Français', 'diff': 'Moyen', 'q': 'Quel est le synonyme de "pérégrination" ?', 'a': 'Voyage', 'w': ['Pause', 'Sommeil', 'Repas'], 'pts': 10, 'time': 10},
    {'id': 'fr5', 'type': 'flash', 'cat': 'Français', 'diff': 'Moyen', 'q': 'Quel mot signifie "qui ne peut pas être lu" ?', 'a': 'Illisible', 'w': ['Invisible', 'Irréel', 'Incroyable'], 'pts': 5, 'time': 5},
    {'id': 'fr6', 'type': 'multiple', 'cat': 'Français', 'diff': 'Moyen', 'q': 'Quel est le féminin de "acteur" ?', 'a': 'Actrice', 'w': ['Acteuse', 'Acteure', 'Actor'], 'pts': 10, 'time': 8},
    {'id': 'fr7', 'type': 'multiple', 'cat': 'Français', 'diff': 'Difficile', 'q': 'Que signifie "ubiquité" ?', 'a': 'Être partout à la fois', 'w': ['Être unique', 'Être rapide', 'Être invisible'], 'pts': 15, 'time': 10},
    {'id': 'fr8', 'type': 'true_false', 'cat': 'Français', 'diff': 'Difficile', 'q': 'Le mot "hospitalier" prend deux "l".', 'a': 'Faux', 'w': ['Vrai'], 'pts': 5, 'time': 5},
    {'id': 'fr9', 'type': 'multiple', 'cat': 'Français', 'diff': 'Expert', 'q': 'Quel écrivain a écrit "À la recherche du temps perdu" ?', 'a': 'Marcel Proust', 'w': ['Victor Hugo', 'Émile Zola', 'Gustave Flaubert'], 'pts': 20, 'time': 12},
    {'id': 'fr10', 'type': 'flash', 'cat': 'Français', 'diff': 'Expert', 'q': 'Combien de temps verbaux principaux en français ?', 'a': '8', 'w': ['6', '10', '12'], 'pts': 5, 'time': 5},

    // ===== TECHNOLOGIE / INTERNET (15 questions) =====
    {'id': 'te1', 'type': 'multiple', 'cat': 'Technologie', 'diff': 'Facile', 'q': 'Qui est le fondateur de Microsoft ?', 'a': 'Bill Gates', 'w': ['Steve Jobs', 'Mark Zuckerberg', 'Jeff Bezos'], 'pts': 10, 'time': 8},
    {'id': 'te2', 'type': 'flash', 'cat': 'Technologie', 'diff': 'Facile', 'q': 'Que signifie "www" ?', 'a': 'World Wide Web', 'w': ['Web Wide World', 'World Web Wide', 'Wide World Web'], 'pts': 5, 'time': 5},
    {'id': 'te3', 'type': 'multiple', 'cat': 'Technologie', 'diff': 'Facile', 'q': 'Quel réseau social a été fondé par Mark Zuckerberg ?', 'a': 'Facebook', 'w': ['Twitter', 'Instagram', 'LinkedIn'], 'pts': 10, 'time': 8},
    {'id': 'te4', 'type': 'true_false', 'cat': 'Technologie', 'diff': 'Moyen', 'q': 'Le langage HTML est un langage de programmation.', 'a': 'Faux', 'w': ['Vrai'], 'pts': 5, 'time': 5},
    {'id': 'te5', 'type': 'multiple', 'cat': 'Technologie', 'diff': 'Moyen', 'q': 'Que signifie l\'acronyme HTTP ?', 'a': 'HyperText Transfer Protocol', 'w': ['HighTech Transfer Protocol', 'HyperText Transmission Process', 'Hyper Transfer Text Protocol'], 'pts': 10, 'time': 10},
    {'id': 'te6', 'type': 'flash', 'cat': 'Technologie', 'diff': 'Moyen', 'q': 'Quel moteur de recherche est le plus utilisé ?', 'a': 'Google', 'w': ['Bing', 'Yahoo', 'DuckDuckGo'], 'pts': 5, 'time': 4},
    {'id': 'te7', 'type': 'multiple', 'cat': 'Technologie', 'diff': 'Moyen', 'q': 'Qui a inventé le téléphone ?', 'a': 'Alexander Graham Bell', 'w': ['Thomas Edison', 'Nikola Tesla', 'Guglielmo Marconi'], 'pts': 10, 'time': 8},
    {'id': 'te8', 'type': 'multiple', 'cat': 'Technologie', 'diff': 'Difficile', 'q': 'Quel langage est utilisé pour le développement Android natif ?', 'a': 'Kotlin', 'w': ['Swift', 'Java', 'Python'], 'pts': 15, 'time': 10},
    {'id': 'te9', 'type': 'true_false', 'cat': 'Technologie', 'diff': 'Difficile', 'q': 'Le Wi-Fi est un acronyme de "Wireless Fidelity".', 'a': 'Faux', 'w': ['Vrai'], 'pts': 5, 'time': 5},
    {'id': 'te10', 'type': 'multiple', 'cat': 'Technologie', 'diff': 'Difficile', 'q': 'En quelle année l\'iPhone original est-il sorti ?', 'a': '2007', 'w': ['2005', '2008', '2009'], 'pts': 15, 'time': 10},
    {'id': 'te11', 'type': 'multiple', 'cat': 'Technologie', 'diff': 'Expert', 'q': 'Quel algorithme est utilisé pour le classement Google ?', 'a': 'PageRank', 'w': ['QuickSort', 'Dijkstra', 'AES'], 'pts': 20, 'time': 12},
    {'id': 'te12', 'type': 'flash', 'cat': 'Technologie', 'diff': 'Expert', 'q': 'Combien de bits dans un octet ?', 'a': '8', 'w': ['4', '16', '32'], 'pts': 5, 'time': 4},
    {'id': 'te13', 'type': 'true_false', 'cat': 'Technologie', 'diff': 'Facile', 'q': 'Internet et le Web sont la même chose.', 'a': 'Faux', 'w': ['Vrai'], 'pts': 5, 'time': 5},
    {'id': 'te14', 'type': 'multiple', 'cat': 'Technologie', 'diff': 'Moyen', 'q': 'Quel est le système d\'exploitation le plus utilisé sur mobile ?', 'a': 'Android', 'w': ['iOS', 'Windows', 'Linux'], 'pts': 10, 'time': 8},
    {'id': 'te15', 'type': 'flash', 'cat': 'Technologie', 'diff': 'Difficile', 'q': 'Que signifie "RAM" ?', 'a': 'Random Access Memory', 'w': ['Read Access Memory', 'Run Access Mode', 'Real Application Memory'], 'pts': 5, 'time': 5},

    // ===== CINÉMA (12 questions) =====
    {'id': 'ci1', 'type': 'multiple', 'cat': 'Cinéma', 'diff': 'Facile', 'q': 'Quel film met en scène le personnage de Jack Dawson ?', 'a': 'Titanic', 'w': ['Avatar', 'Inception', 'The Revenant'], 'pts': 10, 'time': 8},
    {'id': 'ci2', 'type': 'flash', 'cat': 'Cinéma', 'diff': 'Facile', 'q': 'Quel est le film d\'animation Pixar sur un poisson-clown ?', 'a': 'Le Monde de Nemo', 'w': ['Finding Dory', 'Ratatouille', 'Toy Story'], 'pts': 5, 'time': 5},
    {'id': 'ci3', 'type': 'multiple', 'cat': 'Cinéma', 'diff': 'Facile', 'q': 'Qui a réalisé "Star Wars" ?', 'a': 'George Lucas', 'w': ['Steven Spielberg', 'James Cameron', 'Ridley Scott'], 'pts': 10, 'time': 8},
    {'id': 'ci4', 'type': 'multiple', 'cat': 'Cinéma', 'diff': 'Moyen', 'q': 'Qui a réalisé "Inception" ?', 'a': 'Christopher Nolan', 'w': ['Steven Spielberg', 'James Cameron', 'David Fincher'], 'pts': 10, 'time': 10},
    {'id': 'ci5', 'type': 'multiple', 'cat': 'Cinéma', 'diff': 'Moyen', 'q': 'Quel film a gagné l\'Oscar 2020 du meilleur film ?', 'a': 'Parasite', 'w': ['1917', 'Joker', 'Once Upon a Time in Hollywood'], 'pts': 10, 'time': 10},
    {'id': 'ci6', 'type': 'flash', 'cat': 'Cinéma', 'diff': 'Moyen', 'q': 'Quel acteur joue Iron Man dans le MCU ?', 'a': 'Robert Downey Jr.', 'w': ['Chris Evans', 'Chris Hemsworth', 'Mark Ruffalo'], 'pts': 5, 'time': 4},
    {'id': 'ci7', 'type': 'multiple', 'cat': 'Cinéma', 'diff': 'Difficile', 'q': 'Quel film a remporté le plus d\'Oscars de l\'histoire ?', 'a': 'Titanic', 'w': ['Ben-Hur', 'Le Seigneur des Anneaux', 'La La Land'], 'pts': 15, 'time': 12, 'exp': 'Titanic a remporté 11 Oscars en 1998.'},
    {'id': 'ci8', 'type': 'true_false', 'cat': 'Cinéma', 'diff': 'Difficile', 'q': 'Le film "The Dark Knight" a été réalisé par Christopher Nolan.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'ci9', 'type': 'multiple', 'cat': 'Cinéma', 'diff': 'Expert', 'q': 'Qui a réalisé "Pulp Fiction" ?', 'a': 'Quentin Tarantino', 'w': ['Martin Scorsese', 'David Lynch', 'Coen Brothers'], 'pts': 20, 'time': 10},
    {'id': 'ci10', 'type': 'flash', 'cat': 'Cinéma', 'diff': 'Expert', 'q': 'Quel acteur a joué le Joker dans "The Dark Knight" ?', 'a': 'Heath Ledger', 'w': ['Joaquin Phoenix', 'Jack Nicholson', 'Jared Leto'], 'pts': 5, 'time': 4},
    {'id': 'ci11', 'type': 'multiple', 'cat': 'Cinéma', 'diff': 'Moyen', 'q': 'Dans quel film trouve-t-on le personnage "Hannibal Lecter" ?', 'a': 'Le Silence des Agneaux', 'w': ['Seven', 'Psychose', 'Fight Club'], 'pts': 10, 'time': 10},
    {'id': 'ci12', 'type': 'true_false', 'cat': 'Cinéma', 'diff': 'Difficile', 'q': 'Avatar (2009) est le film le plus rentable de l\'histoire.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},

    // ===== MUSIQUE (10 questions) =====
    {'id': 'mu1', 'type': 'multiple', 'cat': 'Musique', 'diff': 'Facile', 'q': 'Quel groupe a interprété "Bohemian Rhapsody" ?', 'a': 'Queen', 'w': ['The Beatles', 'Led Zeppelin', 'Pink Floyd'], 'pts': 10, 'time': 8},
    {'id': 'mu2', 'type': 'flash', 'cat': 'Musique', 'diff': 'Facile', 'q': 'Combien de cordes a une guitare classique ?', 'a': '6', 'w': ['4', '8', '12'], 'pts': 5, 'time': 4},
    {'id': 'mu3', 'type': 'multiple', 'cat': 'Musique', 'diff': 'Facile', 'q': 'Quel instrument possède 88 touches ?', 'a': 'Le piano', 'w': ['L\'orgue', 'Le clavecin', 'Le synthétiseur'], 'pts': 10, 'time': 8},
    {'id': 'mu4', 'type': 'multiple', 'cat': 'Musique', 'diff': 'Moyen', 'q': 'Qui est surnommé "The King of Pop" ?', 'a': 'Michael Jackson', 'w': ['Prince', 'Elvis Presley', 'Madonna'], 'pts': 10, 'time': 8},
    {'id': 'mu5', 'type': 'multiple', 'cat': 'Musique', 'diff': 'Moyen', 'q': 'Quel compositeur est devenu sourd ?', 'a': 'Beethoven', 'w': ['Mozart', 'Bach', 'Chopin'], 'pts': 10, 'time': 8},
    {'id': 'mu6', 'type': 'true_false', 'cat': 'Musique', 'diff': 'Moyen', 'q': 'Le hip-hop est né dans le Bronx dans les années 1970.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'mu7', 'type': 'multiple', 'cat': 'Musique', 'diff': 'Difficile', 'q': 'Quel album des Beatles est souvent considéré comme le meilleur ?', 'a': 'Sgt. Pepper\'s', 'w': ['Abbey Road', 'Revolver', 'The White Album'], 'pts': 15, 'time': 10},
    {'id': 'mu8', 'type': 'flash', 'cat': 'Musique', 'diff': 'Difficile', 'q': 'Quel instrument Stradivarius est le plus célèbre ?', 'a': 'Violon', 'w': ['Violoncelle', 'Alto', 'Contrebasse'], 'pts': 5, 'time': 5},
    {'id': 'mu9', 'type': 'multiple', 'cat': 'Musique', 'diff': 'Expert', 'q': 'Quel artiste a le plus vendu de disques de l\'histoire ?', 'a': 'The Beatles', 'w': ['Michael Jackson', 'Elvis Presley', 'Madonna'], 'pts': 20, 'time': 12},
    {'id': 'mu10', 'type': 'true_false', 'cat': 'Musique', 'diff': 'Expert', 'q': 'Le "Do majeur" est considéré comme la tonalité la plus simple.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},

    // ===== JEUX VIDÉO (10 questions) =====
    {'id': 'jv1', 'type': 'multiple', 'cat': 'Jeux vidéo', 'diff': 'Facile', 'q': 'Quel jeu a popularisé le mode Battle Royale ?', 'a': 'PUBG', 'w': ['Fortnite', 'Call of Duty', 'Apex Legends'], 'pts': 10, 'time': 10},
    {'id': 'jv2', 'type': 'true_false', 'cat': 'Jeux vidéo', 'diff': 'Facile', 'q': 'Mario est un personnage créé par Nintendo.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'jv3', 'type': 'multiple', 'cat': 'Jeux vidéo', 'diff': 'Facile', 'q': 'Quel est le jeu vidéo le plus vendu de tous les temps ?', 'a': 'Minecraft', 'w': ['GTA V', 'Tetris', 'Wii Sports'], 'pts': 10, 'time': 8},
    {'id': 'jv4', 'type': 'flash', 'cat': 'Jeux vidéo', 'diff': 'Moyen', 'q': 'Quelle console a été la première PlayStation ?', 'a': 'PS1', 'w': ['PS2', 'PS3', 'PSP'], 'pts': 5, 'time': 4},
    {'id': 'jv5', 'type': 'multiple', 'cat': 'Jeux vidéo', 'diff': 'Moyen', 'q': 'Quel jeu a été développé par Mojang ?', 'a': 'Minecraft', 'w': ['Terraria', 'Roblox', 'Fortnite'], 'pts': 10, 'time': 8},
    {'id': 'jv6', 'type': 'multiple', 'cat': 'Jeux vidéo', 'diff': 'Moyen', 'q': 'Dans quel jeu trouve-t-on le personnage "Lara Croft" ?', 'a': 'Tomb Raider', 'w': ['Uncharted', 'Resident Evil', 'Assassin\'s Creed'], 'pts': 10, 'time': 8},
    {'id': 'jv7', 'type': 'multiple', 'cat': 'Jeux vidéo', 'diff': 'Difficile', 'q': 'Quel jeu a remporté le Game of the Year 2018 ?', 'a': 'God of War', 'w': ['Red Dead Redemption 2', 'Spider-Man', 'Celeste'], 'pts': 15, 'time': 10},
    {'id': 'jv8', 'type': 'true_false', 'cat': 'Jeux vidéo', 'diff': 'Difficile', 'q': 'La Nintendo Switch est sortie en 2017.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'jv9', 'type': 'multiple', 'cat': 'Jeux vidéo', 'diff': 'Expert', 'q': 'Quelle entreprise a créé la PlayStation ?', 'a': 'Sony', 'w': ['Nintendo', 'Microsoft', 'Sega'], 'pts': 20, 'time': 8},
    {'id': 'jv10', 'type': 'flash', 'cat': 'Jeux vidéo', 'diff': 'Expert', 'q': 'Quel est le record de vitesse sur "Speed Run" de Super Mario 64 ?', 'a': 'Env. 7 min', 'w': ['Env. 5 min', 'Env. 10 min', 'Env. 15 min'], 'pts': 5, 'time': 5},

    // ===== AFRIQUE (10 questions) =====
    {'id': 'af1', 'type': 'multiple', 'cat': 'Afrique', 'diff': 'Facile', 'q': 'Quel est le plus long fleuve d\'Afrique ?', 'a': 'Le Nil', 'w': ['Le Congo', 'Le Niger', 'Le Zambèze'], 'pts': 10, 'time': 8},
    {'id': 'af2', 'type': 'flash', 'cat': 'Afrique', 'diff': 'Facile', 'q': 'Combien de pays compte l\'Afrique ?', 'a': '54', 'w': ['48', '52', '56'], 'pts': 5, 'time': 5},
    {'id': 'af3', 'type': 'multiple', 'cat': 'Afrique', 'diff': 'Facile', 'q': 'Quel est le pays le plus peuplé d\'Afrique ?', 'a': 'Nigeria', 'w': ['Éthiopie', 'RDC', 'Égypte'], 'pts': 10, 'time': 8},
    {'id': 'af4', 'type': 'true_false', 'cat': 'Afrique', 'diff': 'Moyen', 'q': 'Le Kilimandjaro est le plus haut sommet d\'Afrique.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'af5', 'type': 'multiple', 'cat': 'Afrique', 'diff': 'Moyen', 'q': 'Quelle est la capitale de l\'Éthiopie ?', 'a': 'Addis-Abeba', 'w': ['Nairobi', 'Kampala', 'Dakar'], 'pts': 10, 'time': 10},
    {'id': 'af6', 'type': 'flash', 'cat': 'Afrique', 'diff': 'Moyen', 'q': 'Quel désert couvre une grande partie de l\'Afrique du Nord ?', 'a': 'Sahara', 'w': ['Kalahari', 'Namib', 'Gobi'], 'pts': 5, 'time': 4},
    {'id': 'af7', 'type': 'multiple', 'cat': 'Afrique', 'diff': 'Difficile', 'q': 'Quel pays africain était appelé "Haute-Volta" ?', 'a': 'Burkina Faso', 'w': ['Mali', 'Niger', 'Sénégal'], 'pts': 15, 'time': 12},
    {'id': 'af8', 'type': 'multiple', 'cat': 'Afrique', 'diff': 'Difficile', 'q': 'Quel lac africain est le plus grand ?', 'a': 'Lac Victoria', 'w': ['Lac Tanganyika', 'Lac Malawi', 'Lac Tchad'], 'pts': 15, 'time': 10},
    {'id': 'af9', 'type': 'multiple', 'cat': 'Afrique', 'diff': 'Expert', 'q': 'En quelle année l\'Afrique du Sud a-t-elle organisé la Coupe du Monde ?', 'a': '2010', 'w': ['2006', '2014', '2018'], 'pts': 20, 'time': 10},
    {'id': 'af10', 'type': 'true_false', 'cat': 'Afrique', 'diff': 'Expert', 'q': 'Le Maroc est le seul pays africain à avoir atteint les demi-finales de la Coupe du Monde.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},

    // ===== ENVIRONNEMENT (10 questions) =====
    {'id': 'env1', 'type': 'multiple', 'cat': 'Environnement', 'diff': 'Facile', 'q': 'Quel gaz à effet de serre est le plus connu ?', 'a': 'CO2', 'w': ['Méthane', 'Ozone', 'Protoxyde d\'azote'], 'pts': 10, 'time': 8},
    {'id': 'env2', 'type': 'flash', 'cat': 'Environnement', 'diff': 'Facile', 'q': 'Quel pourcentage de l\'eau sur Terre est douce ?', 'a': '2.5%', 'w': ['1%', '5%', '10%'], 'pts': 5, 'time': 5},
    {'id': 'env3', 'type': 'multiple', 'cat': 'Environnement', 'diff': 'Facile', 'q': 'Quel est le plus grand biome terrestre ?', 'a': 'La forêt boréale', 'w': ['La forêt tropicale', 'La toundra', 'Le désert'], 'pts': 10, 'time': 10},
    {'id': 'env4', 'type': 'true_false', 'cat': 'Environnement', 'diff': 'Moyen', 'q': 'Les océans produisent plus de 50% de l\'oxygène terrestre.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'env5', 'type': 'multiple', 'cat': 'Environnement', 'diff': 'Moyen', 'q': 'Quel accord international vise à limiter le réchauffement climatique ?', 'a': 'Accord de Paris', 'w': ['Protocole de Kyoto', 'Conférence de Rio', 'Accord de Copenhague'], 'pts': 10, 'time': 10},
    {'id': 'env6', 'type': 'flash', 'cat': 'Environnement', 'diff': 'Moyen', 'q': 'Combien de temps met une bouteille en plastique à se décomposer ?', 'a': '450 ans', 'w': ['100 ans', '250 ans', '1000 ans'], 'pts': 5, 'time': 5},
    {'id': 'env7', 'type': 'multiple', 'cat': 'Environnement', 'diff': 'Difficile', 'q': 'Quelle est la principale source d\'énergie renouvelable dans le monde ?', 'a': 'Hydroélectricité', 'w': ['Solaire', 'Éolien', 'Géothermie'], 'pts': 15, 'time': 10},
    {'id': 'env8', 'type': 'true_false', 'cat': 'Environnement', 'diff': 'Difficile', 'q': 'La couche d\'ozone se situe dans la stratosphère.', 'a': 'Vrai', 'w': ['Faux'], 'pts': 5, 'time': 5},
    {'id': 'env9', 'type': 'multiple', 'cat': 'Environnement', 'diff': 'Expert', 'q': 'Quel pays est le plus grand émetteur de CO2 au monde ?', 'a': 'Chine', 'w': ['États-Unis', 'Inde', 'Russie'], 'pts': 20, 'time': 10},
    {'id': 'env10', 'type': 'flash', 'cat': 'Environnement', 'diff': 'Expert', 'q': 'Quel est le seuil de réchauffement climatique visé par l\'Accord de Paris ?', 'a': '1.5°C', 'w': ['1°C', '2°C', '2.5°C'], 'pts': 5, 'time': 5},
  ];

  static List<Question> getAll() {
    return _raw.map((r) => Question(
      id: r['id'] as String,
      type: r['type'] as String,
      category: r['cat'] as String,
      difficulty: r['diff'] as String,
      questionText: r['q'] as String,
      correctAnswer: r['a'] as String,
      wrongAnswers: List<String>.from(r['w'] as List),
      points: (r['pts'] as int?) ?? 10,
      timeLimit: (r['time'] as int?) ?? 10,
      explanation: r['exp'] as String?,
    )).toList();
  }

  static List<Question> getByCategory(String category) {
    return getAll().where((q) => q.category == category).toList();
  }

  static List<Question> getByDifficulty(String difficulty) {
    return getAll().where((q) => q.difficulty == difficulty).toList();
  }

  static List<Question> getByCategoryAndDifficulty(String category, String difficulty) {
    return getAll().where((q) => q.category == category && q.difficulty == difficulty).toList();
  }

  static List<String> getAllCategories() {
    return _raw.map((r) => r['cat'] as String).toSet().toList()..sort();
  }
}
