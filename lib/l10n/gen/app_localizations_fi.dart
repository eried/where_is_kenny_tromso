// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appTitle => 'Missä Kenny?';

  @override
  String get navDistance => 'Etäisyys';

  @override
  String get navSounds => 'Äänet';

  @override
  String get navModel => '3D-malli';

  @override
  String get distanceTitle => 'Etäisyys Kennyyn';

  @override
  String get loadingMessages =>
      'Mmmph mmph mmmph!\nMissä Kenny on?\nVoi luoja, missä Kenny on?!\nKenny? KENNY!\nEtsitään kultaista patsasta...\nKuulostellaan vaimeita ääniä...';

  @override
  String get gpsAccuracyTitle => 'GPS-tarkkuus';

  @override
  String gpsCurrentAccuracy(String meters) {
    return 'Nykyinen tarkkuus: $meters metriä';
  }

  @override
  String get accuracyExcellent => 'Erinomainen';

  @override
  String get accuracyGood => 'Hyvä';

  @override
  String get accuracyPoor => 'Heikko';

  @override
  String get gpsExcellentText =>
      'GPS-signaalisi on erinomainen! Etäisyydet ovat hyvin tarkkoja.';

  @override
  String get gpsGoodText =>
      'GPS-signaali on hyvä. Etäisyys voi heittää muutaman metrin.';

  @override
  String get gpsPoorText =>
      'GPS-signaali on heikko. Siirry avoimelle paikalle, niin tarkkuus paranee.';

  @override
  String get compassTitle => 'Kompassi';

  @override
  String compassAccuracy(String degrees) {
    return 'Kompassin tarkkuus: ±$degrees°';
  }

  @override
  String get compassAccuracyUnknown => 'Kompassin tarkkuus: tuntematon';

  @override
  String get compassGoodText =>
      'Hyvä: etäisyyden ympärillä oleva nuoli osoittaa suoraan Kennyyn.';

  @override
  String get compassCalibrateText =>
      'Ei juuri nyt tarkka. Liikuta puhelinta muutaman kerran kahdeksikon muotoisesti, kaukana autoista ja metallista.';

  @override
  String get gotIt => 'Selvä';

  @override
  String get errorGpsOffTitle => 'GPS on pois päältä';

  @override
  String get errorGpsOffText => 'Laita sijainti päälle löytääksesi Kennyn';

  @override
  String get errorPermissionTitle => 'Sijaintilupa tarvitaan';

  @override
  String get errorPermissionText =>
      'Tarvitsemme sijaintisi löytääksemme Kennyn';

  @override
  String get errorBlockedTitle => 'Sijainti estetty';

  @override
  String get errorBlockedText => 'Salli sijainti asetuksista';

  @override
  String get errorReducedTitle => 'Tarkka sijainti tarvitaan';

  @override
  String get errorReducedText =>
      'Laita tarkka sijainti päälle, niin etäisyys on oikea';

  @override
  String get actionEnableGps => 'Laita GPS päälle';

  @override
  String get actionGrantPermission => 'Anna lupa';

  @override
  String get actionOpenSettings => 'Avaa asetukset';

  @override
  String get actionCheckAgain => 'Tarkista uudelleen';

  @override
  String get unitMetric => 'Metrinen';

  @override
  String get unitImperial => 'Brittiläinen';

  @override
  String get accuracyLabel => 'Tarkkuus (m)';

  @override
  String get soundOn => 'Ääni PÄÄLLÄ';

  @override
  String get soundOff => 'Ääni POIS';

  @override
  String get tooFarTitle => 'Olet liian kaukana!';

  @override
  String get tooFarSubtitle => 'Tule lähemmäs Norjaa';

  @override
  String get youFoundKenny => 'LÖYSIT KENNYN!';

  @override
  String get cardinals => 'P,KO,I,KA,E,LO,L,LU';

  @override
  String compassKennyIsTo(String direction) {
    return 'Kenny on suunnassa $direction';
  }

  @override
  String compassStraightAhead(String direction) {
    return 'Suoraan edessä · $direction';
  }

  @override
  String compassTurnRight(int degrees, String direction) {
    return 'Käänny oikealle $degrees° · $direction';
  }

  @override
  String compassTurnLeft(int degrees, String direction) {
    return 'Käänny vasemmalle $degrees° · $direction';
  }

  @override
  String compassSemantics(String caption) {
    return 'Suunta Kennyyn: $caption';
  }

  @override
  String get warmer => 'Lämpenee!';

  @override
  String get colder => 'Kylmenee…';

  @override
  String get cardTitle => 'LÖYSIN KENNYN!';

  @override
  String cardVisit(String date, int count) {
    return '$date · $count. käynti';
  }

  @override
  String get takeSelfie => 'Ota selfie';

  @override
  String get share => 'Jaa';

  @override
  String get close => 'Sulje';

  @override
  String get hashtagsHint =>
      'Aihetunnisteet kopioidaan jaettaessa: liitä ne julkaisuusi';

  @override
  String shareError(String error) {
    return 'Jakaminen epäonnistui: $error';
  }

  @override
  String get shareCaption => 'Löysin Kennyn Tromsøn Finnlandsfjelletiltä! 🧡';

  @override
  String get modelParts => 'Osat';

  @override
  String get modelWireframe => 'Rautalankamalli';

  @override
  String modelPrintedIn(String material) {
    return 'tulostettu: $material';
  }

  @override
  String get aboutTitle => 'Tietoa Kennystä';

  @override
  String get revealTitle => 'Paljastetaanko sijainti?';

  @override
  String get revealBody =>
      'Haluatko varmasti paljastaa Kennyn tarkan sijainnin?\n\nPuolet hauskuudesta on löytää hänet itse Finnlandsfjelletiltä!';

  @override
  String get keepHidden => 'Pidä salassa';

  @override
  String get reveal => 'Paljasta';

  @override
  String get statueTitle => 'Kenny-patsas';

  @override
  String get statueSubtitle => 'Finnlandsfjellet, Tromsø, Norja';

  @override
  String get mysteryTitle => 'Vuoren mysteeri';

  @override
  String get mysteryBody =>
      'Heinäkuussa 2025 retkeilijät löysivät Finnlandsfjellet-vuorelta Tromsøssä, Norjassa, jotain epätavallista: kullanhohtoisen pronssinvärisen patsaan huolellisesti asetellun kivikehän keskeltä.\n\nAina Wikestad Sundfær (52) oli retkellä koiransa kanssa, kun hän huomasi jotain kiiltävää avoimessa maastossa. Aluksi hän luuli sitä Buddhaksi tai uskonnolliseksi hahmoksi. Mutta piilotetut kasvot ja tunnusomainen huppu paljastivat totuuden: se oli Kenny McCormick South Parkista!\n\nMysteerinen ilmestys päätyi valtakunnallisiin uutisiin ja nousi kesän puheenaiheeksi Pohjois-Norjassa.';

  @override
  String get artistTitle => 'Patsaan tekijä';

  @override
  String get artistBody =>
      'Mysteeri ratkesi, kun taiteilija astui esiin. Patsaan oli tehnyt Erwin Ried, Tromsøssä asuva chileläinen ohjelmistoinsinööri.\n\nKennyn piti \"tulla kaapista\" suunniteltua aiemmin, kun paikallislehti löysi vanhan Reddit-julkaisun patsaan rakentamisesta. Julkaisu nosti esiin yllättävän kulttuurieron. Amerikkalaiset arvostelivat patsaan sijoittamista koskemattomaan luontoon, kun taas norjalaiset ottivat sen innolla vastaan. Jotkut norjalaiset jopa väittivät, että Kenny \"beriker naturen\" (rikastuttaa luontoa) ja tuo vuoristomaisemaan luonnetta.\n\nKun Erwiniltä kysyttiin, miksi juuri Kenny, hän selitti:\n\"South Park on lempisarjani! Minusta Kenny ja Tromsø sopivat hyvin yhteen. Hän tulee rakastamaan lunta, revontulia (nordlys) ja paljon muuta.\"\n\nYhdessä ystävänsä Cristophe Dierickin kanssa Erwin kantoi 14-kiloisen Kenny-veistoksen Finnlandsfjelletille.';

  @override
  String get creationTitle => 'Näin patsas syntyi';

  @override
  String get creationBody =>
      'Tämä ei ole mikä tahansa patsas. Se on rakkauden ja insinööritaidon tulos:\n\n• 14 kiloa ABS-muovia\n• 3D-tulostettu kahden viikon aikana\n• Tulostettu useana osana\n• Lukemattomia tunteja kokoamista ja liimaamista\n• Säänkestävä rakenne\n• Kahden ihmisen kantama vuorelle\n\nPatsas on suunniteltu kestämään ankarat arktiset olosuhteet. Jäätävistä talvista keskiyön auringon kesiin.\n\nKatso 3D-mallin ja tulostuksen tiedot alta Tekijät-osiosta.';

  @override
  String get locationTitle => 'Sijainti';

  @override
  String get revealLocation => 'Paljasta sijainti';

  @override
  String get kennysLocation => 'Kennyn sijainti';

  @override
  String get latitude => 'Leveysaste';

  @override
  String get longitude => 'Pituusaste';

  @override
  String get altitude => 'Korkeus';

  @override
  String altitudeValue(String meters) {
    return '$meters metriä';
  }

  @override
  String get tapToOpenMaps => 'Napauta avataksesi Kartoissa';

  @override
  String get officialTitle => 'Virallinen vastaus';

  @override
  String get officialBody =>
      'Tromsøn kunnan ulkoiluneuvoja Henrik Romsaas kertoi Nordlys-lehdelle:\n\n\"Kennyllä ei ole lupaa \'asua\' Finnlandsfjelletillä. Niin kauan kuin siitä ei aiheudu saastumista, se ei ole vaaraksi muille eikä estä kulkua, se saa minun puolestani jäädä sinne, kunnes joku päättää toisin.\"';

  @override
  String get whyTitle => 'Miksi Kenny?';

  @override
  String get whyBody =>
      '\"Oh my God, they placed Kenny!\"\n\nKenny McCormick tunnetaan vaimeasta puheestaan (hupun takia), ikävästä tavastaan kuolla lähes joka jaksossa sekä kuolemattomasta lausahduksesta: \"Oh my God, they killed Kenny! You bastard!\"\n\nKenny valittiin, koska hän edustaa huumoria, sitkeyttä ja sitä odottamatonta iloa, kun löytää jotain absurdia kauniista ja syrjäisestä paikasta.';

  @override
  String get newsTitle => 'Uutisissa';

  @override
  String get tagTitle => 'Merkitse Kenny somessa';

  @override
  String get hashtagsCopied => 'Aihetunnisteet kopioitu leikepöydälle!';

  @override
  String get tapToCopyHashtags => 'Napauta kopioidaksesi kaikki aihetunnisteet';

  @override
  String get visitTitle => 'Vieraile Kennyn luona';

  @override
  String get visitBody =>
      'Kenny odottaa sinua! Olitpa South Park -fani, innokas retkeilijä tai luovien taideteosten ystävä, retki Kennyn luo kannattaa.\n\nMuista:\n• Ota kuva Kennyn kanssa\n• Kunnioita kivikehää\n• Älä jätä jälkiä (paitsi jalanjälkiä)\n• Jaa käyntisi somessa!';

  @override
  String get creditsTitle => 'Tekijät';

  @override
  String get creditAppStatue => 'Sovellus & patsas';

  @override
  String get credit3dModel => '3D-malli';

  @override
  String get creditPrintedOn => 'Tulostettu';

  @override
  String get creditSounds => 'Ääniefektit';

  @override
  String get disclaimerTitle => 'VASTUUVAPAUSLAUSEKE';

  @override
  String get disclaimerBody =>
      'South Park, Kenny McCormick sekä kaikki niihin liittyvät hahmot ja elementit ovat Comedy Centralin / Paramount Globalin tavaramerkkejä.\n\nTämä on epävirallinen faniprojekti. Tällä sovelluksella tai sen tekijällä ei ole mitään yhteyttä Comedy Centraliin, Paramountiin, South Park Studiosiin, Matt Stoneen tai Trey Parkeriin, eikä niiltä ole saatu valtuutusta tai hyväksyntää.\n\nTämä projekti on tehty rakkaudella ja kunnioituksella sarjaa kohtaan. Tekijänoikeuksien loukkaamista ei ole tarkoitettu.';

  @override
  String get privacyPolicy => 'Tietosuojakäytäntö';

  @override
  String get privacySettings => 'Tietosuoja-asetukset';

  @override
  String get msgTooFar =>
      'Kenny odottaa sinua Tromsøssä, Norjassa!\nAika varata lento pohjoiseen!\nNorja soittaa... vastaatko?\nKenny ei näe sinua täältä edes kiikarilla.\nOlet niin kaukana, että Kenny luulee sinua myytiksi.\nJuonenkäänne: sinun pitää oikeasti matkustaa sinne.\nGPS sanoo: \'Ootko ihan tosissas?\'\nKenny: \'Odotan täällä sitten... ikuisesti kai.\'\nVoisit kävellä, mutta en suosittele.\nKennyllä alkaa olla kylmä odotellessa.';

  @override
  String get msgVeryFar =>
      'Vielä aika kaukana, mutta ainakin yrität!\nOlet ehkä jossain Norjan suunnalla?\nKenny melkein aistii läsnäolosi... ei oikeastaan.\nMaratoonari olisi jo väsynyt.\nOletko harkinnut teleporttausta?\nLuvassa maisemareitti!\nLämpenee... no, maantieteellisesti oikeastaan kylmenee.\nKenny: \'Onko joku tulossa? Haloo?\'\nTuhannen mailin matka alkaa yhdellä askeleella... ja monella kilometrillä.\nPakkaa eväät, tässä menee hetki.';

  @override
  String get msgFar =>
      'Pitkä matka, mutta sen arvoinen!\nJatka vain, perillä ollaan aikanaan!\nKenny on jossain tuolla ylhäällä odottamassa...\nTäydellinen etäisyys seikkailulle!\nKeitä kahvit, matkaa on vielä reilusti.\nArktinen tuuli kutsuu sinua nimeltä!\nKenny: \'Kyllä minä jaksan odottaa. Olen muovia.\'\nOlet oikeilla jäljillä!\nVain muutama mäki... ja vuori... ja vuono.\nTätä varten jalat on tehty!\nKunnon patikointi ei ole koskaan pahaa tehnyt.\nKenny harjoittelee poseerauksia saapumistasi varten.\nMaisemat palkitsevat!\nSeikkailutila: PÄÄLLÄ';

  @override
  String get msgMediumFar =>
      'Nyt alkaa tapahtua!\nKenny alkaa innostua!\nEi hassumpaa! Jatka samaan malliin!\nTämän voisi hölkätä... jossain ajassa.\nVuoristoilma lähestyy!\nKenny: \'Taidan kuulla askelia!\'\nHyvin etenee, mestari!\nPatsas odottaa vierastaan!\nReipas kävely... muutaman tunnin.\nKenny kiillottaa huppuaan sinua varten!\nOlet virallisesti \'lähistöllä\'!\nPaikallinen GPS: \'Lämpenee!\'\nKenny melkein haistaa päättäväisyytesi.\nLähtölaskenta on alkanut!';

  @override
  String get msgGettingCloser =>
      'Lämpenee...\nKenny aistii häiriön Voimassa!\nOlet jo naapurustossa!\nEi enää pitkä matka, jatka!\nLoppusuora lähestyy!\nKenny: \'Mmmph mmph!\' (Se on innostusta)\nTämän voisi spurtata! Älä tee sitä, mutta voisit.\nMelkein huutoetäisyydellä!\nVuori on tuossa!\nKenny tanssahtelee!\nMelkein tunnet ne 14 kiloa ABS-muovia!\nNyt alkaa olla totta!\nLegenda odottaa!\nLoppupomon alue!\nKennyä jännittää jo!\nSeikkailusi on lähes päätöksessä!';

  @override
  String get msgPrettyClose =>
      'Niin lähellä! Kenny on ihan lähistöllä!\nOlette käytännössä naapureita!\nEnää lyhyt kävely!\nKenny: \'Kuulen puhelimesi!\'\nOranssi parka on lähellä...\nSaatat nähdä kullan välkettä!\nKohta selfien aika!\nKenny valmistelee parasta poseeraustaan!\nKivikehä odottaa!\nIhan tuon mäen takana... ehkä.\nMelkoinen arktinen treeni!\nKennyn sydän hakkaisi, jos hänellä olisi sellainen!\nHetki lähestyy!\nTarkista kameran akku!\nOlet loppusuoralla!';

  @override
  String get msgVeryClose =>
      'Katso ympärillesi, Kenny on lähellä!\nKenny näkee sinut luultavasti jo!\nAika alkaa etsiä!\nOranssi hahmo odottaa!\nOlet käytännössä perillä!\nKenny: \'Täällä!\'\nNäetkö kivet?\nPyhä maa on lähellä!\nKuvaushetki lähestyy!\nKenny vilkuttaa! (Ei oikeasti, hän on muovia)\nSilmät auki, etsi oranssia!\nMysteeri paljastuu!\nKirjoitat historiaa!\nPatsas on ulottuvillasi!\nKenny tekee parhaan patsasimitaationsa!\nMelkein kosketusetäisyydellä!';

  @override
  String get msgAlmostThere =>
      'Olet NIIN LÄHELLÄ!\nKenny on ihan tuossa!\nEnää muutama askel!\nNäetkö oranssin?!\nLEGENDA ON LÄHELLÄ!\nKenny: \'MMMPH MMPH MMPH!\'\nVoitto on käsillä!\nSeikkailusi on melkein valmis!\n14 kiloa loistoa odottaa!\nKivikehä näkyvissä?\nKenny tanssii ilotanssia!\nSaavutus melkein avattu!\nEnnustus toteutuu!\nLoppulähestyminen!\nValmistaudu johonkin mahtavaan!';

  @override
  String get msgSoClose =>
      'IHAN TUOSSA!\nKENNY ON KIRJAIMELLISESTI IHAN TUOSSA!\nKÄÄNNY YMPÄRI!\nVOIT KOSKEA HÄNTÄ!\nHETKI ON KOITTANUT!\nKenny: *innostuneita muoviääniä*\nMAALI NÄKYVISSÄ!\nVOITONTANSSIN AIKA!\nLEGENDA SEISOO EDESSÄSI!\n14 KILOA PUHDASTA TAIDETTA!\nOTA SE KUVA!\nPAISTATTELE KUNNIASSA!\nLÖYSIT HÄNET!\nTEHTÄVÄ SUORITETTU!\nKENNY HYVÄKSYY!';

  @override
  String get msgYouMadeIt =>
      'OLET KÄYTÄNNÖSSÄ PERILLÄ!\nHALAA KENNYÄ!\nSAAVUTUS AVATTU: KENNY LÖYDETTY!\nSINÄ TEIT SEN! IHAN OIKEASTI!\nKenny: \'Mmmph!\' (Tervetuloa!)\nKivikehä toivottaa sinut tervetulleeksi!\n14 kiloa loistavaa ABS-muovia!\nLöysit arktisen Kennyn!\nTämä on se hetki!\nMysteerinen patsas paljastuu!\nOta KAIKKI kuvat!\nKenny arvostaa omistautumistasi!\nArktisen legendan status: SAAVUTETTU!\nOlet nyt osa tarinaa!\nKenny on odottanut sinua!\nMatka kannatti!\nMuista ottaa kuva!\nKenny: *iloisia vaimeita ääniä*\nTeit pyhiinvaellusmatkan!\nLEGENDAARISTA!';
}
