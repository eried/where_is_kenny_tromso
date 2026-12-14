// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Où est Kenny ?';

  @override
  String get navDistance => 'Distance';

  @override
  String get navSounds => 'Sons';

  @override
  String get navModel => 'Modèle 3D';

  @override
  String get distanceTitle => 'Distance jusqu\'à Kenny';

  @override
  String get loadingMessages =>
      'Mmmph mmph mmmph !\nOù est Kenny ?\nOh mon Dieu, où est Kenny ?!\nKenny ? KENNY !\nÀ la recherche de la statue dorée...\nDétection de sons étouffés...';

  @override
  String get gpsAccuracyTitle => 'Précision GPS';

  @override
  String gpsCurrentAccuracy(String meters) {
    return 'Précision actuelle : $meters mètres';
  }

  @override
  String get accuracyExcellent => 'Excellente';

  @override
  String get accuracyGood => 'Bonne';

  @override
  String get accuracyPoor => 'Faible';

  @override
  String get gpsExcellentText =>
      'Ton signal GPS est excellent ! La distance est très précise.';

  @override
  String get gpsGoodText =>
      'Le signal GPS est bon. La distance peut varier de quelques mètres.';

  @override
  String get gpsPoorText =>
      'Le signal GPS est faible. Va dans un endroit dégagé pour une meilleure précision.';

  @override
  String get compassTitle => 'Boussole';

  @override
  String compassAccuracy(String degrees) {
    return 'Précision de la boussole : ±$degrees°';
  }

  @override
  String get compassAccuracyUnknown => 'Précision de la boussole : inconnue';

  @override
  String get compassGoodText =>
      'Bien : la flèche autour de la distance pointe droit vers Kenny.';

  @override
  String get compassCalibrateText =>
      'Pas précise pour l\'instant. Fais quelques huit avec ton téléphone, loin des voitures et du métal.';

  @override
  String get gotIt => 'Compris';

  @override
  String get errorGpsOffTitle => 'GPS désactivé';

  @override
  String get errorGpsOffText => 'Active la localisation pour trouver Kenny';

  @override
  String get errorPermissionTitle => 'Accès à la position requis';

  @override
  String get errorPermissionText =>
      'Nous avons besoin de ta position pour localiser Kenny';

  @override
  String get errorBlockedTitle => 'Position bloquée';

  @override
  String get errorBlockedText => 'Autorise la localisation dans les réglages';

  @override
  String get errorReducedTitle => 'Position précise requise';

  @override
  String get errorReducedText =>
      'Active la position précise pour une distance exacte';

  @override
  String get actionEnableGps => 'Activer le GPS';

  @override
  String get actionGrantPermission => 'Autoriser';

  @override
  String get actionOpenSettings => 'Ouvrir les réglages';

  @override
  String get actionCheckAgain => 'Réessayer';

  @override
  String get unitMetric => 'Métrique';

  @override
  String get unitImperial => 'Impérial';

  @override
  String get accuracyLabel => 'Précision (m)';

  @override
  String get soundOn => 'Son ON';

  @override
  String get soundOff => 'Son OFF';

  @override
  String get tooFarTitle => 'Tu es bien trop loin !';

  @override
  String get tooFarSubtitle => 'Rapproche-toi de la Norvège';

  @override
  String get youFoundKenny => 'TU AS TROUVÉ KENNY !';

  @override
  String get cardinals => 'N,NE,E,SE,S,SO,O,NO';

  @override
  String compassKennyIsTo(String direction) {
    return 'Kenny : direction $direction';
  }

  @override
  String compassStraightAhead(String direction) {
    return 'Tout droit · $direction';
  }

  @override
  String compassTurnRight(int degrees, String direction) {
    return 'Tourne de $degrees° à droite · $direction';
  }

  @override
  String compassTurnLeft(int degrees, String direction) {
    return 'Tourne de $degrees° à gauche · $direction';
  }

  @override
  String compassSemantics(String caption) {
    return 'Direction de Kenny : $caption';
  }

  @override
  String get warmer => 'Tu chauffes !';

  @override
  String get colder => 'Tu refroidis…';

  @override
  String get cardTitle => 'J\'AI TROUVÉ KENNY !';

  @override
  String cardVisit(String date, int count) {
    return '$date · visite n° $count';
  }

  @override
  String get takeSelfie => 'Prendre un selfie';

  @override
  String get share => 'Partager';

  @override
  String get close => 'Fermer';

  @override
  String get hashtagsHint =>
      'Les hashtags sont copiés au partage : colle-les dans ta publication';

  @override
  String shareError(String error) {
    return 'Partage impossible : $error';
  }

  @override
  String get shareCaption =>
      'J\'ai trouvé Kenny sur le Finnlandsfjellet, à Tromsø ! 🧡';

  @override
  String get modelParts => 'Pièces';

  @override
  String get modelWireframe => 'Filaire';

  @override
  String modelPrintedIn(String material) {
    return 'imprimé en $material';
  }

  @override
  String get aboutTitle => 'À propos de Kenny';

  @override
  String get revealTitle => 'Révéler l\'emplacement ?';

  @override
  String get revealBody =>
      'Tu es sûr de vouloir révéler l\'emplacement exact de Kenny ?\n\nLa moitié du plaisir, c\'est de le trouver toi-même sur le Finnlandsfjellet !';

  @override
  String get keepHidden => 'Garder le secret';

  @override
  String get reveal => 'Révéler';

  @override
  String get statueTitle => 'La statue de Kenny';

  @override
  String get statueSubtitle => 'Finnlandsfjellet, Tromsø, Norvège';

  @override
  String get mysteryTitle => 'Le mystère de la montagne';

  @override
  String get mysteryBody =>
      'En juillet 2025, des randonneurs sur le Finnlandsfjellet, à Tromsø (Norvège), ont fait une découverte insolite : une statue en bronze doré trônant au milieu d\'un cercle de pierres soigneusement disposées.\n\nAina Wikestad Sundfær (52 ans) se promenait avec son chien quand elle a aperçu quelque chose de brillant dans le paysage dégagé. Elle a d\'abord cru à un bouddha ou à une figure religieuse. Mais le visage caché et la capuche si reconnaissable ont révélé la vérité : c\'était Kenny McCormick de South Park !\n\nCette mystérieuse apparition a fait la une des médias nationaux et est devenue la sensation de l\'été dans le nord de la Norvège.';

  @override
  String get artistTitle => 'L\'artiste derrière la statue';

  @override
  String get artistBody =>
      'Le mystère a été résolu quand l\'artiste s\'est fait connaître. Erwin Ried, un ingénieur logiciel chilien installé à Tromsø, avait créé la statue.\n\nKenny a dû « sortir de l\'ombre » plus tôt que prévu lorsqu\'un journal local a découvert un ancien post Reddit sur la fabrication de la statue. Ce post a provoqué un clivage culturel inattendu : les Américains ont critiqué l\'installation d\'une statue en pleine nature préservée, tandis que les Norvégiens l\'ont accueillie avec enthousiasme. Certains Norvégiens ont même affirmé que Kenny « beriker naturen » (enrichit la nature) en donnant du caractère au paysage de montagne.\n\nQuand on lui a demandé pourquoi Kenny, Erwin a expliqué :\n« South Park est ma série préférée ! Je trouve que Kenny et Tromsø vont bien ensemble. Il va adorer la neige, les aurores boréales (nordlys) et bien plus encore. »\n\nAvec son ami Cristophe Dierick, Erwin a porté la sculpture de Kenny de 14 kg jusqu\'au sommet du Finnlandsfjellet.';

  @override
  String get creationTitle => 'La création';

  @override
  String get creationBody =>
      'Ce n\'est pas une statue comme les autres. C\'est le fruit de beaucoup d\'amour et d\'ingénierie :\n\n• 14 kilogrammes de plastique ABS\n• Imprimée en 3D pendant deux semaines\n• Imprimée en plusieurs pièces\n• D\'innombrables heures d\'assemblage et de collage\n• Construction résistante aux intempéries\n• Portée jusqu\'en haut de la montagne par deux personnes\n\nLa statue a été conçue pour résister aux rudes conditions arctiques. Des hivers glacials aux étés sous le soleil de minuit.\n\nVoir la section Crédits ci-dessous pour les détails du modèle 3D et de l\'impression.';

  @override
  String get locationTitle => 'L\'emplacement';

  @override
  String get revealLocation => 'Révéler l\'emplacement';

  @override
  String get kennysLocation => 'Position de Kenny';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';

  @override
  String get altitude => 'Altitude';

  @override
  String altitudeValue(String meters) {
    return '$meters mètres';
  }

  @override
  String get tapToOpenMaps => 'Touche pour ouvrir la carte';

  @override
  String get officialTitle => 'Réponse officielle';

  @override
  String get officialBody =>
      'Henrik Romsaas, conseiller en activités de plein air à la municipalité de Tromsø, a déclaré au journal Nordlys :\n\n« Kenny n\'a pas l\'autorisation de \'vivre\' sur le Finnlandsfjellet. Cependant, tant qu\'il ne pollue pas, ne présente pas de danger pour les autres et ne gêne pas le passage, je pense qu\'il peut rester là jusqu\'à ce que quelqu\'un en décide autrement. »';

  @override
  String get whyTitle => 'Pourquoi Kenny ?';

  @override
  String get whyBody =>
      '\"Oh my God, they placed Kenny!\"\n\nKenny McCormick est connu pour sa voix étouffée (à cause de sa capuche), sa fâcheuse tendance à mourir dans presque chaque épisode, et sa réplique culte : \"Oh my God, they killed Kenny! You bastard!\"\n\nLe choix de Kenny symbolise l\'humour, la résilience et la joie inattendue de tomber sur quelque chose d\'absurde dans un endroit magnifique et isolé.';

  @override
  String get newsTitle => 'Dans les médias';

  @override
  String get tagTitle => 'Identifie Kenny en ligne';

  @override
  String get hashtagsCopied => 'Hashtags copiés !';

  @override
  String get tapToCopyHashtags => 'Touche pour copier tous les hashtags';

  @override
  String get visitTitle => 'Rendre visite à Kenny';

  @override
  String get visitBody =>
      'Kenny t\'attend ! Que tu sois fan de South Park, passionné de randonnée ou amateur d\'installations artistiques originales, la balade jusqu\'à Kenny vaut le détour.\n\nN\'oublie pas de :\n• Prendre une photo avec Kenny\n• Respecter le cercle de pierres\n• Ne laisser aucune trace (sauf tes empreintes)\n• Partager ta visite en ligne !';

  @override
  String get creditsTitle => 'Crédits';

  @override
  String get creditAppStatue => 'App et statue';

  @override
  String get credit3dModel => 'Modèle 3D';

  @override
  String get creditPrintedOn => 'Imprimé sur';

  @override
  String get creditSounds => 'Effets sonores';

  @override
  String get disclaimerTitle => 'AVERTISSEMENT';

  @override
  String get disclaimerBody =>
      'South Park, Kenny McCormick ainsi que tous les personnages et éléments associés sont des marques de Comedy Central / Paramount Global.\n\nCeci est un projet de fan non officiel. Ni cette application ni son créateur n\'ont de lien avec Comedy Central, Paramount, South Park Studios, Matt Stone ou Trey Parker, ni n\'ont reçu d\'autorisation ou de soutien de leur part.\n\nCe projet a été réalisé avec amour et respect pour la série. Aucune atteinte au droit d\'auteur n\'est recherchée.';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get privacySettings => 'Paramètres de confidentialité';

  @override
  String get msgTooFar =>
      'Kenny t\'attend à Tromsø, en Norvège !\nIl est temps de réserver un vol pour l\'Arctique !\nLa Norvège t\'appelle... tu décroches ?\nKenny ne te voit même pas d\'ici.\nTu es si loin que Kenny pense que tu es un mythe.\nRebondissement : il va falloir vraiment y aller.\nLe GPS dit : « Sérieusement ? »\nKenny : « Bon, j\'attends ici... pour toujours, j\'imagine. »\nTu pourrais y aller à pied, mais je ne te le conseille pas.\nKenny commence à avoir froid à force de t\'attendre.';

  @override
  String get msgVeryFar =>
      'Encore assez loin, mais au moins tu essaies !\nTu es vaguement dans le coin de la Norvège, peut-être ?\nKenny sent presque ta présence... enfin, pas vraiment.\nUn marathonien serait déjà épuisé.\nTu as pensé à la téléportation ?\nUn trajet panoramique t\'attend !\nTu chauffes... enfin, géographiquement tu refroidis.\nKenny : « Il y a quelqu\'un ? Allô ? »\nUn voyage de mille kilomètres commence par... beaucoup d\'autres kilomètres.\nPrends un casse-croûte, ça va prendre un moment.';

  @override
  String get msgFar =>
      'Encore un long chemin, mais ça vaut le coup !\nContinue, tu finiras par arriver !\nKenny est quelque part là-haut, à t\'attendre...\nLa distance parfaite pour une aventure !\nPrends un café, il te reste de la route.\nLe vent arctique t\'appelle !\nKenny : « Je peux attendre. Je suis en plastique. »\nTu es sur la bonne voie !\nEncore quelques collines... et montagnes... et fjords.\nC\'est à ça que servent les jambes !\nUne bonne rando n\'a jamais fait de mal à personne.\nKenny répète ses poses pour ton arrivée.\nLa vue en vaudra la peine !\nMode aventure : ACTIVÉ';

  @override
  String get msgMediumFar =>
      'Ça avance !\nKenny commence à s\'impatienter !\nPas mal ! Continue comme ça !\nTu pourrais faire ça en courant... en un certain temps.\nL\'air de la montagne se rapproche !\nKenny : « J\'entends des pas, on dirait ! »\nTu progresses, champion !\nLa statue attend son visiteur !\nUne petite marche rapide... de plusieurs heures.\nKenny astique sa capuche pour toi !\nTu es officiellement « dans le coin » !\nGPS local : « Tu chauffes ! »\nKenny sent presque ta détermination.\nLe compte à rebours a commencé !';

  @override
  String get msgGettingCloser =>
      'Tu chauffes...\nKenny ressent une perturbation dans la Force !\nTu es dans le quartier !\nPlus très loin, continue !\nLa dernière ligne droite approche !\nKenny : « Mmmph mmph ! » (Traduction : il est ravi)\nTu pourrais sprinter ! Ne le fais pas, mais tu pourrais.\nPresque à portée de voix !\nLa montagne est juste là !\nKenny fait une petite danse !\nTu sens presque les 14 kg de plastique ABS !\nÇa devient sérieux !\nLa légende t\'attend !\nTerritoire du boss final !\nKenny est tout nerveux d\'impatience !\nTa quête touche à sa fin !';

  @override
  String get msgPrettyClose =>
      'Tout près ! Kenny n\'est pas loin !\nVous êtes presque voisins maintenant !\nPlus qu\'une petite marche !\nKenny : « J\'entends ton téléphone ! »\nLa parka orange est proche...\nTu vas peut-être apercevoir un éclat doré !\nBientôt l\'heure du selfie !\nKenny prépare sa plus belle pose !\nLe cercle de pierres t\'attend !\nJuste derrière cette colline... peut-être.\nEntraînement arctique en cours !\nLe cœur de Kenny battrait la chamade s\'il en avait un !\nLe moment approche !\nVérifie la batterie de ton appareil !\nTu es dans la dernière ligne droite !';

  @override
  String get msgVeryClose =>
      'Regarde autour de toi, Kenny est proche !\nKenny te voit sûrement déjà !\nC\'est le moment de chercher !\nLa silhouette orange t\'attend !\nTu y es presque !\nKenny : « Par ici ! »\nTu vois les pierres ?\nLe lieu sacré est proche !\nOccasion photo en approche !\nKenny te fait coucou ! (Pas vraiment, il est en plastique)\nOuvre l\'œil, cherche l\'orange !\nLe mystère se dévoile !\nTu écris l\'histoire !\nLa statue est à ta portée !\nKenny fait sa meilleure imitation de statue !\nPresque à portée de main !';

  @override
  String get msgAlmostThere =>
      'Tu es TOUT PRÈS !\nKenny est juste là !\nPlus que quelques pas !\nTu vois l\'orange ?!\nLA LÉGENDE EST PROCHE !\nKenny : « MMMPH MMPH MMPH ! »\nLa victoire est imminente !\nTa quête est presque terminée !\n14 kg de gloire t\'attendent !\nCercle de pierres en vue ?\nKenny fait la danse de la joie !\nSuccès presque débloqué !\nLa prophétie s\'accomplit !\nApproche finale !\nPrépare-toi à du grandiose !';

  @override
  String get msgSoClose =>
      'JUSTE LÀ !\nKENNY EST LITTÉRALEMENT JUSTE LÀ !\nRETOURNE-TOI !\nTU PEUX LE TOUCHER !\nLE MOMENT EST VENU !\nKenny : *bruits de plastique surexcité*\nOBJECTIF EN VUE !\nC\'EST L\'HEURE DE LA DANSE DE LA VICTOIRE !\nLA LÉGENDE SE DRESSE DEVANT TOI !\n14 KG D\'ART À L\'ÉTAT PUR !\nPRENDS LA PHOTO !\nSAVOURE TA GLOIRE !\nTU L\'AS TROUVÉ !\nQUÊTE ACCOMPLIE !\nKENNY APPROUVE !';

  @override
  String get msgYouMadeIt =>
      'TU Y ES PRESQUE !\nFAIS UN CÂLIN À KENNY !\nSUCCÈS DÉBLOQUÉ : KENNY TROUVÉ !\nTU L\'AS FAIT ! TU L\'AS VRAIMENT FAIT !\nKenny : « Mmmph ! » (Bienvenue !)\nLe cercle de pierres te souhaite la bienvenue !\n14 kg de plastique ABS dans toute sa splendeur !\nTu as trouvé le Kenny arctique !\nC\'est le moment !\nLa mystérieuse statue se dévoile !\nPrends TOUTES les photos !\nKenny apprécie ta persévérance !\nStatut de légende arctique : ATTEINT !\nTu fais maintenant partie de l\'histoire !\nKenny t\'attendait !\nLe voyage en valait la peine !\nN\'oublie pas de prendre une photo !\nKenny : *sons étouffés de bonheur*\nTu as accompli le pèlerinage !\nLÉGENDAIRE !';
}
