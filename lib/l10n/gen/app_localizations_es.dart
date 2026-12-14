// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => '¿Dónde está Kenny?';

  @override
  String get navDistance => 'Distancia';

  @override
  String get navSounds => 'Sonidos';

  @override
  String get navModel => 'Modelo 3D';

  @override
  String get distanceTitle => 'Distancia a Kenny';

  @override
  String get loadingMessages =>
      '¡Mmmph mmph mmmph!\n¿Dónde está Kenny?\n¡¿Dios mío, dónde está Kenny?!\n¿Kenny? ¡KENNY!\nBuscando la estatua dorada...\nRastreando sonidos ahogados...';

  @override
  String get gpsAccuracyTitle => 'Precisión del GPS';

  @override
  String gpsCurrentAccuracy(String meters) {
    return 'Precisión actual: $meters metros';
  }

  @override
  String get accuracyExcellent => 'Excelente';

  @override
  String get accuracyGood => 'Buena';

  @override
  String get accuracyPoor => 'Baja';

  @override
  String get gpsExcellentText =>
      '¡Tu señal GPS es excelente! La distancia es muy precisa.';

  @override
  String get gpsGoodText =>
      'La señal GPS es buena. La distancia puede variar unos metros.';

  @override
  String get gpsPoorText =>
      'La señal GPS es débil. Prueba en un lugar despejado para mejorar la precisión.';

  @override
  String get compassTitle => 'Brújula';

  @override
  String compassAccuracy(String degrees) {
    return 'Precisión de la brújula: ±$degrees°';
  }

  @override
  String get compassAccuracyUnknown => 'Precisión de la brújula: desconocida';

  @override
  String get compassGoodText =>
      'Bien: la flecha alrededor de la distancia apunta directa a Kenny.';

  @override
  String get compassCalibrateText =>
      'Ahora mismo no es precisa. Mueve el móvil dibujando un ocho varias veces, lejos de coches y metal.';

  @override
  String get gotIt => 'Entendido';

  @override
  String get errorGpsOffTitle => 'GPS desactivado';

  @override
  String get errorGpsOffText => 'Activa la ubicación para encontrar a Kenny';

  @override
  String get errorPermissionTitle => 'Se necesita tu ubicación';

  @override
  String get errorPermissionText =>
      'Necesitamos acceso a tu ubicación para localizar a Kenny';

  @override
  String get errorBlockedTitle => 'Ubicación bloqueada';

  @override
  String get errorBlockedText =>
      'Concede el permiso de ubicación en los ajustes';

  @override
  String get errorReducedTitle => 'Se necesita ubicación precisa';

  @override
  String get errorReducedText =>
      'Activa la ubicación precisa para una distancia exacta';

  @override
  String get actionEnableGps => 'Activar GPS';

  @override
  String get actionGrantPermission => 'Dar permiso';

  @override
  String get actionOpenSettings => 'Abrir ajustes';

  @override
  String get actionCheckAgain => 'Comprobar de nuevo';

  @override
  String get unitMetric => 'Métrico';

  @override
  String get unitImperial => 'Imperial';

  @override
  String get accuracyLabel => 'Precisión (m)';

  @override
  String get soundOn => 'Con sonido';

  @override
  String get soundOff => 'Sin sonido';

  @override
  String get tooFarTitle => '¡Estás demasiado lejos!';

  @override
  String get tooFarSubtitle => 'Acércate a Noruega';

  @override
  String get youFoundKenny => '¡HAS ENCONTRADO A KENNY!';

  @override
  String get cardinals => 'N,NE,E,SE,S,SO,O,NO';

  @override
  String compassKennyIsTo(String direction) {
    return 'Kenny está al $direction';
  }

  @override
  String compassStraightAhead(String direction) {
    return 'Todo recto · $direction';
  }

  @override
  String compassTurnRight(int degrees, String direction) {
    return 'Gira $degrees° a la derecha · $direction';
  }

  @override
  String compassTurnLeft(int degrees, String direction) {
    return 'Gira $degrees° a la izquierda · $direction';
  }

  @override
  String compassSemantics(String caption) {
    return 'Dirección hacia Kenny: $caption';
  }

  @override
  String get warmer => '¡Caliente!';

  @override
  String get colder => 'Frío…';

  @override
  String get cardTitle => '¡HE ENCONTRADO A KENNY!';

  @override
  String cardVisit(String date, int count) {
    return '$date · visita n.º $count';
  }

  @override
  String get takeSelfie => 'Hacer selfie';

  @override
  String get share => 'Compartir';

  @override
  String get close => 'Cerrar';

  @override
  String get hashtagsHint =>
      'Al compartir se copian los hashtags: pégalos en tu publicación';

  @override
  String shareError(String error) {
    return 'No se pudo compartir: $error';
  }

  @override
  String get shareCaption =>
      '¡He encontrado a Kenny en Finnlandsfjellet, Tromsø! 🧡';

  @override
  String get modelParts => 'Piezas';

  @override
  String get modelWireframe => 'Malla';

  @override
  String modelPrintedIn(String material) {
    return 'impreso en $material';
  }

  @override
  String get aboutTitle => 'Sobre Kenny';

  @override
  String get revealTitle => '¿Revelar ubicación?';

  @override
  String get revealBody =>
      '¿Seguro que quieres revelar la ubicación exacta de Kenny?\n\n¡La mitad de la gracia es encontrarlo tú mismo en Finnlandsfjellet!';

  @override
  String get keepHidden => 'Mantener en secreto';

  @override
  String get reveal => 'Revelar';

  @override
  String get statueTitle => 'La estatua de Kenny';

  @override
  String get statueSubtitle => 'Finnlandsfjellet, Tromsø, Noruega';

  @override
  String get mysteryTitle => 'El misterio de la montaña';

  @override
  String get mysteryBody =>
      'En julio de 2025, unos excursionistas en la montaña Finnlandsfjellet, en Tromsø (Noruega), descubrieron algo insólito: una estatua de bronce dorado dentro de un círculo de piedras cuidadosamente colocadas.\n\nAina Wikestad Sundfær (52) paseaba con su perro cuando vio algo brillante en medio del paisaje abierto. Al principio pensó que era un Buda o una figura religiosa. Pero la cara oculta y la inconfundible capucha revelaron la verdad: ¡era Kenny McCormick de South Park!\n\nSu misteriosa aparición salió en las noticias nacionales y se convirtió en la sensación del verano en el norte de Noruega.';

  @override
  String get artistTitle => 'El artista detrás de la estatua';

  @override
  String get artistBody =>
      'El misterio se resolvió cuando el artista dio la cara. Erwin Ried, un ingeniero de software chileno que vive en Tromsø, había creado la estatua.\n\nKenny tuvo que «salir a la luz» antes de lo previsto cuando un periódico local encontró un antiguo post de Reddit sobre la construcción de la estatua. El post desató una inesperada división cultural: los estadounidenses criticaron que se colocara una estatua en plena naturaleza virgen, mientras que los noruegos la acogieron con entusiasmo. Algunos noruegos incluso dijeron que Kenny \"beriker naturen\" (enriquece la naturaleza) y le da carácter al paisaje de montaña.\n\nCuando le preguntaron por qué Kenny, Erwin explicó:\n«¡South Park es mi serie favorita! Siento que Kenny y Tromsø combinan bien. Le van a encantar la nieve, las auroras boreales (nordlys) y mucho más».\n\nJunto a su amigo Cristophe Dierick, Erwin cargó la escultura de Kenny de 14 kg hasta Finnlandsfjellet.';

  @override
  String get creationTitle => 'La creación';

  @override
  String get creationBody =>
      'No es una estatua cualquiera. Es fruto del cariño y la ingeniería:\n\n• 14 kilogramos de plástico ABS\n• Impresa en 3D durante dos semanas\n• Impresa en varias piezas\n• Incontables horas de montaje y pegado\n• Construcción resistente a la intemperie\n• Subida a la montaña por dos personas\n\nLa estatua fue diseñada para soportar las duras condiciones del Ártico. De inviernos helados a veranos de sol de medianoche.\n\nMás abajo, en Créditos, encontrarás los detalles del modelo 3D y la impresión.';

  @override
  String get locationTitle => 'La ubicación';

  @override
  String get revealLocation => 'Revelar ubicación';

  @override
  String get kennysLocation => 'Ubicación de Kenny';

  @override
  String get latitude => 'Latitud';

  @override
  String get longitude => 'Longitud';

  @override
  String get altitude => 'Altitud';

  @override
  String altitudeValue(String meters) {
    return '$meters metros';
  }

  @override
  String get tapToOpenMaps => 'Toca para abrir en Mapas';

  @override
  String get officialTitle => 'Respuesta oficial';

  @override
  String get officialBody =>
      'Henrik Romsaas, asesor de actividades al aire libre del municipio de Tromsø, declaró al periódico Nordlys:\n\n«Kenny no tiene permiso para \'vivir\' en Finnlandsfjellet. Sin embargo, mientras no contamine, no suponga un peligro para nadie ni obstaculice el paso, creo que puede quedarse ahí hasta que alguien decida lo contrario».';

  @override
  String get whyTitle => '¿Por qué Kenny?';

  @override
  String get whyBody =>
      '\"Oh my God, they placed Kenny!\"\n\nKenny McCormick es famoso por su voz ahogada (culpa de la capucha), su desafortunada costumbre de morir en casi todos los episodios y su frase inmortal: \"Oh my God, they killed Kenny! You bastard!\"\n\nElegir a Kenny representa el humor, la resiliencia y la alegría inesperada de encontrar algo absurdo en un lugar remoto y precioso.';

  @override
  String get newsTitle => 'En las noticias';

  @override
  String get tagTitle => 'Etiqueta a Kenny';

  @override
  String get hashtagsCopied => '¡Hashtags copiados!';

  @override
  String get tapToCopyHashtags => 'Toca para copiar todos los hashtags';

  @override
  String get visitTitle => 'Visita a Kenny';

  @override
  String get visitBody =>
      '¡Kenny te está esperando! Tanto si eres fan de South Park, amante del senderismo o alguien que aprecia las instalaciones artísticas creativas, la caminata para conocer a Kenny merece la pena.\n\nNo olvides:\n• Hacerte una foto con Kenny\n• Respetar el círculo de piedras\n• No dejar rastro (salvo tus huellas)\n• ¡Compartir tu visita en redes!';

  @override
  String get creditsTitle => 'Créditos';

  @override
  String get creditAppStatue => 'App y estatua';

  @override
  String get credit3dModel => 'Modelo 3D';

  @override
  String get creditPrintedOn => 'Impreso en';

  @override
  String get creditSounds => 'Efectos de sonido';

  @override
  String get disclaimerTitle => 'AVISO LEGAL';

  @override
  String get disclaimerBody =>
      'South Park, Kenny McCormick y todos los personajes y elementos relacionados son marcas comerciales de Comedy Central / Paramount Global.\n\nEste es un proyecto no oficial hecho por fans. Ni esta app ni su creador tienen relación alguna con Comedy Central, Paramount, South Park Studios, Matt Stone ni Trey Parker, ni cuentan con su autorización o respaldo.\n\nEste proyecto se hizo con cariño y respeto por la serie. No se pretende infringir ningún derecho de autor.';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get privacySettings => 'Ajustes de privacidad';

  @override
  String get msgTooFar =>
      '¡Kenny te espera en Tromsø, Noruega!\n¡Hora de reservar un vuelo al Ártico!\nNoruega te llama... ¿vas a contestar?\nKenny ni siquiera te ve desde aquí.\nEstás tan lejos que Kenny cree que eres un mito.\nGiro de guion: tienes que viajar hasta allí de verdad.\nEl GPS dice: «¿Lo dices en serio?»\nKenny: «Yo espero aquí... para siempre, supongo».\nPodrías ir andando, pero no te lo recomiendo.\nKenny se está congelando de tanto esperarte.';

  @override
  String get msgVeryFar =>
      'Todavía bastante lejos, ¡pero al menos lo intentas!\n¿Estás más o menos cerca de Noruega, quizás?\nKenny casi siente tu presencia... la verdad es que no.\nUn corredor de maratón ya estaría agotado.\n¿Has pensado en teletransportarte?\n¡Te espera un viaje con vistas!\nCaliente, caliente... bueno, geográficamente más frío.\nKenny: «¿Viene alguien? ¿Hola?»\nUn viaje de mil kilómetros empieza con... muchos kilómetros más.\nLlévate algo de picar, esto va para largo.';

  @override
  String get msgFar =>
      'Queda mucho, ¡pero merece la pena!\n¡Sigue, que al final llegas!\nKenny está allá arriba en algún sitio, esperando...\n¡Distancia perfecta para una aventura!\nTómate un café, te queda un buen trecho.\n¡El viento ártico te llama!\nKenny: «Puedo esperar. Soy de plástico».\n¡Vas por buen camino!\nSolo unas cuantas colinas más... y montañas... y fiordos.\n¡Para esto sirven las piernas!\nUna buena caminata nunca le hizo daño a nadie.\nKenny ensaya sus poses para tu llegada.\n¡Las vistas merecerán la pena!\nModo aventura: ACTIVADO';

  @override
  String get msgMediumFar =>
      '¡Esto va avanzando!\n¡Kenny empieza a emocionarse!\n¡Nada mal! ¡Sigue así!\nPodrías llegar corriendo en... un buen rato.\n¡El aire de montaña está cada vez más cerca!\nKenny: «¡Creo que oigo pasos!»\n¡Vas progresando, campeón!\n¡La estatua espera a su visitante!\nUn paseo ligero... de varias horas.\n¡Kenny está sacándole brillo a su capucha para ti!\n¡Ya estás oficialmente «por la zona»!\nGPS local: «¡Caliente!»\nKenny casi puede oler tu determinación.\n¡Empieza la cuenta atrás!';

  @override
  String get msgGettingCloser =>
      'Caliente, caliente...\n¡Kenny siente una perturbación en la Fuerza!\n¡Ya estás en el barrio!\n¡Ya no falta mucho, sigue!\n¡Se acerca el tramo final!\nKenny: «¡Mmmph mmph!» (Eso es emoción)\n¡Podrías ir corriendo! No lo hagas, pero podrías.\n¡Casi a distancia de grito!\n¡La montaña está ahí mismo!\n¡Kenny se está marcando un bailecito!\n¡Ya casi sientes los 14 kg de plástico ABS!\n¡Esto se pone serio!\n¡La leyenda te espera!\n¡Territorio del jefe final!\n¡Kenny está nervioso de la emoción!\n¡Tu misión está a punto de completarse!';

  @override
  String get msgPrettyClose =>
      '¡Muy cerca! ¡Kenny está por aquí!\n¡Ya sois prácticamente vecinos!\n¡Solo un paseíto más!\nKenny: «¡Oigo tu móvil!»\nLa parka naranja está cerca...\n¡Quizá veas un destello dorado!\n¡Casi es hora del selfie!\n¡Kenny está preparando su mejor pose!\n¡El círculo de piedras te espera!\nJusto detrás de esa colina... quizás.\n¡Entrenamiento ártico incluido!\n¡A Kenny le latiría el corazón a mil si tuviera uno!\n¡Se acerca el momento!\n¡Revisa la batería de la cámara!\n¡Estás en la recta final!';

  @override
  String get msgVeryClose =>
      '¡Mira a tu alrededor, Kenny está cerca!\n¡Kenny seguramente ya te ve!\n¡Hora de empezar a buscar!\n¡La figura naranja te espera!\n¡Ya casi estás!\nKenny: «¡Aquí!»\n¿Ves las piedras?\n¡El lugar sagrado está cerca!\n¡Se acerca la foto!\n¡Kenny te saluda! (Bueno, no, es de plástico)\n¡Busca algo naranja!\n¡El misterio se revela!\n¡Estás haciendo historia!\n¡La estatua está a tu alcance!\n¡Kenny hace su mejor imitación de estatua!\n¡Casi lo puedes tocar!';

  @override
  String get msgAlmostThere =>
      '¡Estás MUY CERCA!\n¡Kenny está justo ahí!\n¡Solo unos pasos más!\n¡¿Ves el naranja?!\n¡LA LEYENDA ESTÁ CERCA!\nKenny: «¡MMMPH MMPH MMPH!»\n¡La victoria es inminente!\n¡Tu misión está casi completa!\n¡Te esperan 14 kg de gloria!\n¿Ves el círculo de piedras?\n¡Kenny baila de felicidad!\n¡Logro casi desbloqueado!\n¡La profecía se cumple!\n¡Aproximación final!\n¡Prepárate para algo épico!';

  @override
  String get msgSoClose =>
      '¡AHÍ MISMO!\n¡KENNY ESTÁ LITERALMENTE AHÍ!\n¡DATE LA VUELTA!\n¡PUEDES TOCARLO!\n¡HA LLEGADO EL MOMENTO!\nKenny: *ruidos de plástico emocionado*\n¡META A LA VISTA!\n¡HORA DEL BAILE DE LA VICTORIA!\n¡LA LEYENDA ESTÁ ANTE TI!\n¡14 KG DE ARTE PURO!\n¡HAZ LA FOTO!\n¡DISFRUTA DE LA GLORIA!\n¡LO HAS ENCONTRADO!\n¡MISIÓN CUMPLIDA!\n¡KENNY LO APRUEBA!';

  @override
  String get msgYouMadeIt =>
      '¡YA PRÁCTICAMENTE ESTÁS!\n¡DALE UN ABRAZO A KENNY!\nLOGRO DESBLOQUEADO: ¡KENNY ENCONTRADO!\n¡LO HAS CONSEGUIDO! ¡DE VERDAD LO HAS CONSEGUIDO!\nKenny: «¡Mmmph!» (¡Bienvenido!)\n¡El círculo de piedras te da la bienvenida!\n¡14 kg de gloria en plástico ABS!\n¡Has encontrado al Kenny del Ártico!\n¡Este es el momento!\n¡La misteriosa estatua se revela!\n¡Haz TODAS las fotos!\n¡Kenny valora tu dedicación!\nEstatus de leyenda ártica: ¡CONSEGUIDO!\n¡Ahora eres parte de la historia!\n¡Kenny te estaba esperando!\n¡El viaje ha merecido la pena!\n¡No olvides hacer una foto!\nKenny: *sonidos ahogados de felicidad*\n¡Has completado la peregrinación!\n¡LEGENDARIO!';
}
