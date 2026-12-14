// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Kenny 어디 있어?';

  @override
  String get navDistance => '거리';

  @override
  String get navSounds => '사운드';

  @override
  String get navModel => '3D 모델';

  @override
  String get distanceTitle => 'Kenny까지의 거리';

  @override
  String get loadingMessages =>
      'Mmmph mmph mmmph!\nKenny 어디 있어?\n세상에, Kenny 어디 갔어?!\nKenny? KENNY!\n황금 동상을 찾는 중...\n웅얼거리는 소리를 탐색 중...';

  @override
  String get gpsAccuracyTitle => 'GPS 정확도';

  @override
  String gpsCurrentAccuracy(String meters) {
    return '현재 정확도: ${meters}m';
  }

  @override
  String get accuracyExcellent => '매우 좋음';

  @override
  String get accuracyGood => '좋음';

  @override
  String get accuracyPoor => '나쁨';

  @override
  String get gpsExcellentText => 'GPS 신호가 매우 좋아요! 거리가 아주 정확해요.';

  @override
  String get gpsGoodText => 'GPS 신호가 좋아요. 거리가 몇 미터 정도 차이 날 수 있어요.';

  @override
  String get gpsPoorText => 'GPS 신호가 약해요. 탁 트인 곳으로 이동하면 더 정확해져요.';

  @override
  String get compassTitle => '나침반';

  @override
  String compassAccuracy(String degrees) {
    return '나침반 정확도: ±$degrees°';
  }

  @override
  String get compassAccuracyUnknown => '나침반 정확도: 알 수 없음';

  @override
  String get compassGoodText => '좋음: 거리 주변의 화살표가 Kenny를 정확히 가리켜요.';

  @override
  String get compassCalibrateText =>
      '지금은 정확하지 않아요. 자동차와 금속에서 떨어져 휴대폰을 8자 모양으로 몇 번 움직여 주세요.';

  @override
  String get gotIt => '확인';

  @override
  String get errorGpsOffTitle => 'GPS가 꺼져 있어요';

  @override
  String get errorGpsOffText => 'Kenny를 찾으려면 위치를 켜 주세요';

  @override
  String get errorPermissionTitle => '위치 권한이 필요해요';

  @override
  String get errorPermissionText => 'Kenny를 찾으려면 위치 권한이 필요해요';

  @override
  String get errorBlockedTitle => '위치 권한 차단됨';

  @override
  String get errorBlockedText => '설정에서 위치 권한을 허용해 주세요';

  @override
  String get errorReducedTitle => '정확한 위치가 필요해요';

  @override
  String get errorReducedText => '정확한 거리를 위해 정확한 위치를 켜 주세요';

  @override
  String get actionEnableGps => 'GPS 켜기';

  @override
  String get actionGrantPermission => '권한 허용';

  @override
  String get actionOpenSettings => '설정 열기';

  @override
  String get actionCheckAgain => '다시 확인';

  @override
  String get unitMetric => '미터법';

  @override
  String get unitImperial => '야드파운드법';

  @override
  String get accuracyLabel => '정확도 (m)';

  @override
  String get soundOn => '소리 켜짐';

  @override
  String get soundOff => '소리 꺼짐';

  @override
  String get tooFarTitle => '너무 멀리 있어요!';

  @override
  String get tooFarSubtitle => '노르웨이로 와 주세요';

  @override
  String get youFoundKenny => 'KENNY를 찾았다!';

  @override
  String get cardinals => '북,북동,동,남동,남,남서,서,북서';

  @override
  String compassKennyIsTo(String direction) {
    return 'Kenny는 $direction쪽에 있어요';
  }

  @override
  String compassStraightAhead(String direction) {
    return '직진 · $direction';
  }

  @override
  String compassTurnRight(int degrees, String direction) {
    return '오른쪽으로 $degrees° · $direction';
  }

  @override
  String compassTurnLeft(int degrees, String direction) {
    return '왼쪽으로 $degrees° · $direction';
  }

  @override
  String compassSemantics(String caption) {
    return 'Kenny 방향: $caption';
  }

  @override
  String get warmer => '가까워졌다!';

  @override
  String get colder => '멀어졌다…';

  @override
  String get cardTitle => 'KENNY를 찾았다!';

  @override
  String cardVisit(String date, int count) {
    return '$date · $count번째 방문';
  }

  @override
  String get takeSelfie => '셀카 찍기';

  @override
  String get share => '공유';

  @override
  String get close => '닫기';

  @override
  String get hashtagsHint => '공유하면 해시태그가 복사돼요. 게시물에 붙여 넣으세요';

  @override
  String shareError(String error) {
    return '공유할 수 없어요: $error';
  }

  @override
  String get shareCaption => 'Tromsø의 Finnlandsfjellet에서 Kenny를 찾았다! 🧡';

  @override
  String get modelParts => '부품';

  @override
  String get modelWireframe => '와이어프레임';

  @override
  String modelPrintedIn(String material) {
    return '출력 소재: $material';
  }

  @override
  String get aboutTitle => 'Kenny 소개';

  @override
  String get revealTitle => '위치를 공개할까요?';

  @override
  String get revealBody =>
      '정말 Kenny의 정확한 위치를 공개할까요?\n\nFinnlandsfjellet에서 직접 찾아내는 게 진짜 재미예요!';

  @override
  String get keepHidden => '비밀로 두기';

  @override
  String get reveal => '공개';

  @override
  String get statueTitle => 'Kenny 동상';

  @override
  String get statueSubtitle => 'Finnlandsfjellet, Tromsø, 노르웨이';

  @override
  String get mysteryTitle => '산 위의 미스터리';

  @override
  String get mysteryBody =>
      '2025년 7월, 노르웨이 Tromsø의 Finnlandsfjellet 산을 오르던 등산객들이 특이한 것을 발견했습니다. 정성스럽게 동그랗게 놓인 돌들 한가운데 서 있는 황금빛 청동색 동상이었죠.\n\nAina Wikestad Sundfær(52세)는 개와 함께 하이킹을 하다가 탁 트인 풍경 속에서 반짝이는 무언가를 발견했습니다. 처음에는 불상이나 종교적인 형상이라고 생각했습니다. 하지만 가려진 얼굴과 독특한 후드가 정체를 드러냈습니다. 바로 South Park(사우스 파크)의 Kenny McCormick이었던 거죠!\n\n이 미스터리한 등장은 전국 뉴스에 보도되었고, 북부 노르웨이의 여름 화제가 되었습니다.';

  @override
  String get artistTitle => '동상을 만든 아티스트';

  @override
  String get artistBody =>
      '미스터리는 작가가 직접 나서면서 풀렸습니다. Tromsø에 사는 칠레 출신 소프트웨어 엔지니어 Erwin Ried가 동상을 만든 것이었죠.\n\n지역 신문이 동상 제작 과정을 담은 오래된 Reddit 게시물을 발견하는 바람에 Kenny는 계획보다 일찍 \"정체를 드러내야\" 했습니다. 이 게시물은 예상치 못한 문화적 차이를 드러냈습니다. 미국인들은 때 묻지 않은 자연에 동상을 세운 것을 비판했지만, 노르웨이인들은 열광적으로 반겼습니다. 어떤 노르웨이인들은 Kenny가 \"beriker naturen\"(자연을 풍요롭게 한다)이라며 산의 풍경에 개성을 더해 준다고까지 말했습니다.\n\n왜 하필 Kenny냐는 질문에 Erwin은 이렇게 설명했습니다.\n\"South Park는 제가 가장 좋아하는 시리즈예요! Kenny와 Tromsø는 잘 어울린다고 생각해요. 눈도, 오로라(nordlys)도, 그 밖의 많은 것도 좋아할 거예요.\"\n\nErwin은 친구 Cristophe Dierick과 함께 14kg짜리 Kenny 조각상을 Finnlandsfjellet까지 짊어지고 올라갔습니다.';

  @override
  String get creationTitle => '제작 과정';

  @override
  String get creationBody =>
      '이건 평범한 동상이 아닙니다. 애정과 엔지니어링의 결정체죠:\n\n• ABS 플라스틱 14킬로그램\n• 2주에 걸친 3D 프린팅\n• 여러 부품으로 나누어 출력\n• 셀 수 없이 많은 조립과 접착 시간\n• 비바람에 강한 구조\n• 두 사람이 산 위까지 운반\n\n이 동상은 얼어붙는 겨울부터 백야의 여름까지, 혹독한 북극 환경을 견디도록 설계되었습니다.\n\n3D 모델과 출력에 대한 자세한 내용은 아래 크레딧 섹션을 참고하세요.';

  @override
  String get locationTitle => '위치';

  @override
  String get revealLocation => '위치 공개';

  @override
  String get kennysLocation => 'Kenny의 위치';

  @override
  String get latitude => '위도';

  @override
  String get longitude => '경도';

  @override
  String get altitude => '고도';

  @override
  String altitudeValue(String meters) {
    return '${meters}m';
  }

  @override
  String get tapToOpenMaps => '탭하여 지도에서 열기';

  @override
  String get officialTitle => '공식 입장';

  @override
  String get officialBody =>
      'Tromsø 시의 야외 레크리에이션 자문관 Henrik Romsaas는 Nordlys 신문에 이렇게 말했습니다.\n\n\"Kenny는 Finnlandsfjellet에 \'살\' 허가를 받지 않았습니다. 하지만 오염을 일으키지 않고, 다른 사람에게 위험이 되지 않으며, 통행을 방해하지 않는 한, 누군가 다르게 결정할 때까지 그냥 거기 있어도 된다고 생각합니다.\"';

  @override
  String get whyTitle => '왜 Kenny일까?';

  @override
  String get whyBody =>
      '\"Oh my God, they placed Kenny!\"\n\nKenny McCormick은 (후드 때문에) 웅얼거리는 말투, 거의 매 에피소드마다 죽는 불운한 운명, 그리고 불멸의 명대사로 유명합니다: \"Oh my God, they killed Kenny! You bastard!\"\n\nKenny를 고른 이유는 유머, 회복력, 그리고 아름답고 외딴 곳에서 엉뚱한 것을 발견하는 뜻밖의 기쁨을 담기 위해서입니다.';

  @override
  String get newsTitle => '언론 보도';

  @override
  String get tagTitle => '온라인에서 Kenny 태그하기';

  @override
  String get hashtagsCopied => '해시태그를 클립보드에 복사했어요!';

  @override
  String get tapToCopyHashtags => '탭하여 모든 해시태그 복사';

  @override
  String get visitTitle => 'Kenny 만나러 가기';

  @override
  String get visitBody =>
      'Kenny가 기다리고 있어요! South Park 팬이든, 등산 애호가든, 창의적인 예술 설치물을 좋아하는 사람이든, Kenny를 만나러 가는 길은 그만한 가치가 있어요.\n\n잊지 마세요:\n• Kenny와 함께 사진 찍기\n• 주변에 놓인 돌 흐트러뜨리지 않기\n• 흔적 남기지 않기 (발자국 빼고)\n• 방문 소식을 온라인에 공유하기!';

  @override
  String get creditsTitle => '크레딧';

  @override
  String get creditAppStatue => '앱 & 동상';

  @override
  String get credit3dModel => '3D 모델';

  @override
  String get creditPrintedOn => '출력 장비';

  @override
  String get creditSounds => '효과음';

  @override
  String get disclaimerTitle => '면책 조항';

  @override
  String get disclaimerBody =>
      'South Park, Kenny McCormick 및 모든 관련 캐릭터와 요소는 Comedy Central / Paramount Global의 상표입니다.\n\n이 앱은 비공식 팬 프로젝트입니다. 이 앱과 제작자는 Comedy Central, Paramount, South Park Studios, Matt Stone 또는 Trey Parker와 어떠한 제휴 관계도 없으며, 이들로부터 승인이나 보증을 받지 않았습니다.\n\n이 프로젝트는 작품에 대한 애정과 존중으로 만들어졌습니다. 저작권을 침해할 의도는 없습니다.';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get privacySettings => '개인정보 설정';

  @override
  String get msgTooFar =>
      'Kenny가 노르웨이 Tromsø에서 기다리고 있어요!\n북극행 비행기표를 예매할 시간!\n노르웨이에서 전화가 왔어요... 받을 건가요?\n여기선 Kenny가 당신을 볼 수도 없어요.\n너무 멀어서 Kenny는 당신이 전설 속 존재인 줄 알아요.\n반전: 실제로 가야 합니다.\nGPS: \'지금 진심이야?\'\nKenny: \'여기서 기다릴게... 영원히, 아마도.\'\n걸어갈 수도 있지만, 추천하진 않아요.\nKenny가 기다리다 얼어 가고 있어요.';

  @override
  String get msgVeryFar =>
      '아직 꽤 멀지만, 노력하는 게 어디예요!\n노르웨이 근처... 쯤이려나?\nKenny가 당신의 존재를 거의 느끼고 있어요... 사실 아니에요.\n마라톤 선수도 지금쯤이면 지쳤을 거예요.\n순간이동은 고려해 봤어요?\n멋진 경치의 드라이브가 기다려요!\n가까워지고 있어요... 지리적으로는 더 추워지지만요.\nKenny: \'누구 오는 거야? 여보세요?\'\n천 리 길도... 아직 천 리 남았어요.\n간식 챙기세요, 시간 좀 걸려요.';

  @override
  String get msgFar =>
      '갈 길이 멀지만, 그만한 가치가 있어요!\n계속 가세요, 언젠가는 도착해요!\nKenny는 저 위 어딘가에서 기다리는 중...\n모험하기 딱 좋은 거리!\n커피 한 잔 챙기세요, 갈 길이 꽤 남았어요.\n북극의 바람이 당신의 이름을 부르고 있어요!\nKenny: \'기다릴 수 있어. 난 플라스틱이니까.\'\n제대로 가고 있어요!\n언덕 몇 개만 더... 그리고 산... 그리고 피오르.\n다리는 이럴 때 쓰라고 있는 거죠!\n하이킹은 건강에 최고죠!\nKenny가 당신을 맞이할 포즈를 연습 중이에요.\n경치가 다 보상해 줄 거예요!\n모험 모드: 활성화';

  @override
  String get msgMediumFar =>
      '이제 좀 진전이 있네요!\nKenny가 들뜨기 시작했어요!\n좋아요! 계속 그렇게!\n뛰어갈 수도 있어요... 한참 걸리겠지만.\n산 공기가 느껴지기 시작해요!\nKenny: \'발소리가 들리는 것 같아!\'\n잘하고 있어요, 챔피언!\n동상이 방문객을 기다리고 있어요!\n가벼운 산책... 몇 시간짜리.\nKenny가 당신을 위해 후드를 닦고 있어요!\n공식적으로 \'근처\'에 왔어요!\n현지 GPS: \'가까워지고 있어!\'\nKenny가 당신의 의지를 냄새로 느낄 정도예요.\n카운트다운 시작!';

  @override
  String get msgGettingCloser =>
      '가까워지고 있어요...\nKenny가 포스의 흔들림을 느꼈어요!\n이제 동네까지 왔어요!\n얼마 안 남았어요, 계속 가요!\n마지막 구간이 다가와요!\nKenny: \'Mmmph mmph!\' (신났다는 뜻)\n전력 질주하면 금방이에요! 하진 마세요, 할 수는 있지만.\n소리치면 들릴 거리예요!\n산이 바로 저기 있어요!\nKenny가 신나서 들썩들썩!\nABS 플라스틱 14kg이 거의 느껴져요!\n이제 진짜예요!\n전설이 기다리고 있어요!\n최종 보스 구역!\nKenny가 기대감에 긴장하고 있어요!\n퀘스트 완료가 코앞이에요!';

  @override
  String get msgPrettyClose =>
      '아주 가까워요! Kenny가 근처에 있어요!\n이제 거의 이웃사촌이에요!\n조금만 걸으면 돼요!\nKenny: \'휴대폰 소리가 들려!\'\n주황색 파카가 가까이 있어요...\n황금빛 반짝임이 보일지도!\n곧 셀카 타임!\nKenny가 최고의 포즈를 준비 중이에요!\n돌 테두리가 기다리고 있어요!\n저 언덕 너머에... 아마도.\n북극 운동 제대로 하는 중!\nKenny에게 심장이 있었다면 두근거리고 있을 거예요!\n그 순간이 다가와요!\n카메라 배터리 확인하세요!\n마지막 구간이에요!';

  @override
  String get msgVeryClose =>
      '주위를 둘러보세요, Kenny가 가까이 있어요!\nKenny가 아마 당신을 보고 있을 거예요!\n찾기 시작할 시간!\n주황색 형체가 기다리고 있어요!\n사실상 도착했어요!\nKenny: \'여기야!\'\n돌들이 보이나요?\n성지가 가까워요!\n사진 찍을 기회가 다가와요!\nKenny가 손을 흔들고 있어요! (사실 아니에요, 플라스틱이니까)\n주황색을 찾아보세요!\n미스터리가 모습을 드러내요!\n당신은 역사를 쓰고 있어요!\n동상이 손에 닿을 거리에!\nKenny가 혼신의 동상 연기 중!\n거의 만질 수 있는 거리!';

  @override
  String get msgAlmostThere =>
      '정말 가까워요!\nKenny가 바로 저기 있어요!\n몇 걸음만 더!\n주황색 보여요?!\n전설이 가까이 있다!\nKenny: \'MMMPH MMPH MMPH!\'\n승리가 눈앞에!\n퀘스트가 거의 끝났어요!\n14kg의 영광이 기다려요!\n돌 테두리 발견?\nKenny가 신나서 춤추고 있어요!\n업적 달성 직전!\n예언이 이루어진다!\n최종 접근!\n놀라운 순간에 대비하세요!';

  @override
  String get msgSoClose =>
      '바로 거기!\nKENNY가 진짜 바로 거기 있어요!\n뒤돌아봐요!\n만질 수 있어요!\n드디어 그 순간이에요!\nKenny: *신난 플라스틱 소리*\n목표 포착!\n승리의 춤 타임!\n전설이 당신 앞에 서 있어요!\n순수 예술 14KG!\n사진 찍어요!\n영광을 만끽하세요!\n찾았다!\n퀘스트 완료!\nKENNY도 인정!';

  @override
  String get msgYouMadeIt =>
      '사실상 도착했어요!\nKenny를 안아 주세요!\n업적 달성: KENNY 발견!\n해냈어요! 진짜 해냈어요!\nKenny: \'Mmmph!\' (환영해!)\n돌 테두리가 당신을 환영해요!\nABS 플라스틱 14kg의 영광!\n북극의 Kenny를 찾았어요!\n바로 이 순간이에요!\n미스터리한 동상이 모습을 드러냈어요!\n사진 왕창 찍으세요!\nKenny가 당신의 열정에 감사해요!\n북극 전설 등급: 달성!\n이제 당신도 이야기의 일부예요!\nKenny가 기다리고 있었어요!\n여행할 가치가 있었죠!\n사진 찍는 거 잊지 마세요!\nKenny: *행복한 웅얼거림*\n순례 완료!\n전설 등극!';
}
