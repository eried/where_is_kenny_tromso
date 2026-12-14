// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Kenny はどこ？';

  @override
  String get navDistance => '距離';

  @override
  String get navSounds => 'サウンド';

  @override
  String get navModel => '3Dモデル';

  @override
  String get distanceTitle => 'Kenny までの距離';

  @override
  String get loadingMessages =>
      'Mmmph mmph mmmph!\nKenny はどこ？\nなんてこった、Kenny はどこだ？！\nKenny？ KENNY！\n金色の像を捜索中…\nこもった声をスキャン中…';

  @override
  String get gpsAccuracyTitle => 'GPS精度';

  @override
  String gpsCurrentAccuracy(String meters) {
    return '現在の精度：$meters m';
  }

  @override
  String get accuracyExcellent => '最高';

  @override
  String get accuracyGood => '良好';

  @override
  String get accuracyPoor => '低い';

  @override
  String get gpsExcellentText => 'GPS信号は最高です！距離はとても正確です。';

  @override
  String get gpsGoodText => 'GPS信号は良好です。距離に数メートルの誤差が出ることがあります。';

  @override
  String get gpsPoorText => 'GPS信号が弱いです。見晴らしのいい場所に移動すると精度が上がります。';

  @override
  String get compassTitle => 'コンパス';

  @override
  String compassAccuracy(String degrees) {
    return 'コンパスの精度：±$degrees°';
  }

  @override
  String get compassAccuracyUnknown => 'コンパスの精度：不明';

  @override
  String get compassGoodText => '良好：距離のまわりの矢印がまっすぐ Kenny を指しています。';

  @override
  String get compassCalibrateText =>
      '今は正確ではありません。車や金属から離れて、スマホを8の字に数回動かしてください。';

  @override
  String get gotIt => 'OK';

  @override
  String get errorGpsOffTitle => 'GPSがオフです';

  @override
  String get errorGpsOffText => '位置情報をオンにして Kenny を探そう';

  @override
  String get errorPermissionTitle => '位置情報へのアクセスが必要です';

  @override
  String get errorPermissionText => 'Kenny を見つけるには位置情報へのアクセスが必要です';

  @override
  String get errorBlockedTitle => '位置情報がブロックされています';

  @override
  String get errorBlockedText => '設定で位置情報の利用を許可してください';

  @override
  String get errorReducedTitle => '正確な位置情報が必要です';

  @override
  String get errorReducedText => '正確な距離を出すため「正確な位置情報」をオンにしてください';

  @override
  String get actionEnableGps => 'GPSをオン';

  @override
  String get actionGrantPermission => '許可する';

  @override
  String get actionOpenSettings => '設定を開く';

  @override
  String get actionCheckAgain => '再確認';

  @override
  String get unitMetric => 'メートル法';

  @override
  String get unitImperial => 'ヤード・ポンド法';

  @override
  String get accuracyLabel => '精度 (m)';

  @override
  String get soundOn => 'サウンド ON';

  @override
  String get soundOff => 'サウンド OFF';

  @override
  String get tooFarTitle => '遠すぎます！';

  @override
  String get tooFarSubtitle => 'ノルウェーまで来てね';

  @override
  String get youFoundKenny => 'KENNY を見つけた！';

  @override
  String get cardinals => '北,北東,東,南東,南,南西,西,北西';

  @override
  String compassKennyIsTo(String direction) {
    return 'Kenny は$directionの方向';
  }

  @override
  String compassStraightAhead(String direction) {
    return '正面 · $direction';
  }

  @override
  String compassTurnRight(int degrees, String direction) {
    return '右に $degrees° · $direction';
  }

  @override
  String compassTurnLeft(int degrees, String direction) {
    return '左に $degrees° · $direction';
  }

  @override
  String compassSemantics(String caption) {
    return 'Kenny の方向：$caption';
  }

  @override
  String get warmer => '近づいてる！';

  @override
  String get colder => '遠ざかってる…';

  @override
  String get cardTitle => 'KENNY を見つけた！';

  @override
  String cardVisit(String date, int count) {
    return '$date · $count 回目の訪問';
  }

  @override
  String get takeSelfie => '自撮り';

  @override
  String get share => 'シェア';

  @override
  String get close => '閉じる';

  @override
  String get hashtagsHint => 'シェアするとハッシュタグもコピーされます。投稿に貼り付けてください';

  @override
  String shareError(String error) {
    return 'シェアできませんでした：$error';
  }

  @override
  String get shareCaption => 'Tromsø の Finnlandsfjellet で Kenny を見つけた！🧡';

  @override
  String get modelParts => 'パーツ';

  @override
  String get modelWireframe => 'ワイヤーフレーム';

  @override
  String modelPrintedIn(String material) {
    return '$material でプリント';
  }

  @override
  String get aboutTitle => 'Kenny について';

  @override
  String get revealTitle => '場所を表示しますか？';

  @override
  String get revealBody =>
      '本当に Kenny の正確な場所を表示しますか？\n\nFinnlandsfjellet で自分の力で見つけるのが、いちばんの醍醐味ですよ！';

  @override
  String get keepHidden => '秘密にしておく';

  @override
  String get reveal => '表示';

  @override
  String get statueTitle => 'Kenny 像';

  @override
  String get statueSubtitle => 'Finnlandsfjellet, Tromsø, ノルウェー';

  @override
  String get mysteryTitle => '山の上のミステリー';

  @override
  String get mysteryBody =>
      '2025年7月、ノルウェー・Tromsø の Finnlandsfjellet 山で、ハイカーたちが奇妙なものを発見しました。丁寧に並べられた石の輪の中に立つ、金色がかったブロンズ色の像です。\n\nAina Wikestad Sundfær さん（52歳）は犬と山歩きをしていたとき、開けた景色の中で何かが光っているのに気づきました。最初は仏像か何かの宗教的な像だと思ったそうです。しかし、隠れた顔と特徴的なフードが正体を明かしました。それは South Park（サウスパーク）の Kenny McCormick だったのです！\n\nこの謎の出現は全国ニュースになり、北ノルウェーの夏の大きな話題となりました。';

  @override
  String get artistTitle => '像を作ったアーティスト';

  @override
  String get artistBody =>
      '謎が解けたのは、作者が名乗り出たときでした。像を作ったのは、Tromsø に住むチリ出身のソフトウェアエンジニア、Erwin Ried です。\n\n地元紙が像の制作に関する古い Reddit 投稿を見つけたため、Kenny は予定より早く「カミングアウト」することになりました。この投稿は思わぬ文化の違いを浮き彫りにしました。アメリカ人は手つかずの自然に像を置くことを批判し、ノルウェー人は熱狂的に歓迎したのです。中には、Kenny は「beriker naturen」（自然を豊かにする）存在で、山の景色に個性を添えている、と主張するノルウェー人までいました。\n\nなぜ Kenny なのかと聞かれ、Erwin はこう説明しました。\n「South Park は一番好きな番組なんだ！Kenny と Tromsø はぴったりだと思う。雪もオーロラ（nordlys）も、ほかにもいろいろ気に入るはずだよ。」\n\nErwin は友人の Cristophe Dierick と一緒に、重さ14 kgの Kenny 像を Finnlandsfjellet まで運び上げました。';

  @override
  String get creationTitle => '制作について';

  @override
  String get creationBody =>
      'これはただの像ではありません。愛情とエンジニアリングの結晶です：\n\n• ABS樹脂 14キログラム\n• 2週間かけて3Dプリント\n• 複数のパーツに分けてプリント\n• 組み立てと接着に費やした数えきれない時間\n• 耐候性のある構造\n• 2人で山の上まで運搬\n\nこの像は、凍てつく冬から白夜の夏まで、厳しい北極圏の環境に耐えるよう設計されています。\n\n3Dモデルとプリントの詳細は、下の「クレジット」をご覧ください。';

  @override
  String get locationTitle => '場所';

  @override
  String get revealLocation => '場所を表示';

  @override
  String get kennysLocation => 'Kenny の場所';

  @override
  String get latitude => '緯度';

  @override
  String get longitude => '経度';

  @override
  String get altitude => '標高';

  @override
  String altitudeValue(String meters) {
    return '$meters m';
  }

  @override
  String get tapToOpenMaps => 'タップしてマップで開く';

  @override
  String get officialTitle => '公式の見解';

  @override
  String get officialBody =>
      'Tromsø 市のアウトドアレクリエーション担当アドバイザー、Henrik Romsaas 氏は Nordlys 紙にこう語りました。\n\n「Kenny は Finnlandsfjellet に『住む』許可を得ていません。ただ、汚染を引き起こさず、他人に危険を及ぼさず、通行の妨げにもならない限り、誰かが別の判断をするまで、そのままそこにいてもいいと思います。」';

  @override
  String get whyTitle => 'なぜ Kenny？';

  @override
  String get whyBody =>
      '\"Oh my God, they placed Kenny!\"\n\nKenny McCormick は、フードのせいでこもった話し方、ほぼ毎話死んでしまう不運な体質、そして不朽の決めゼリフで知られています：\"Oh my God, they killed Kenny! You bastard!\"\n\nKenny を選んだのは、ユーモア、不屈の精神、そして美しく人里離れた場所でばかげたものに出会う、思いがけない喜びを表すためです。';

  @override
  String get newsTitle => 'ニュース';

  @override
  String get tagTitle => 'Kenny をタグ付けしよう';

  @override
  String get hashtagsCopied => 'ハッシュタグをコピーしました！';

  @override
  String get tapToCopyHashtags => 'タップしてハッシュタグをすべてコピー';

  @override
  String get visitTitle => 'Kenny に会いに行こう';

  @override
  String get visitBody =>
      'Kenny が待っています！South Park ファンでも、ハイキング好きでも、クリエイティブなアート作品が好きな人でも、Kenny に会いに行く価値は十分あります。\n\nお忘れなく：\n• Kenny と一緒に写真を撮る\n• 石の輪の配置を崩さない\n• 痕跡を残さない（足跡以外は）\n• 訪問をネットでシェアする！';

  @override
  String get creditsTitle => 'クレジット';

  @override
  String get creditAppStatue => 'アプリと像';

  @override
  String get credit3dModel => '3Dモデル';

  @override
  String get creditPrintedOn => '使用プリンター';

  @override
  String get creditSounds => '効果音';

  @override
  String get disclaimerTitle => '免責事項';

  @override
  String get disclaimerBody =>
      'South Park、Kenny McCormick、および関連するすべてのキャラクターと要素は、Comedy Central / Paramount Global の商標です。\n\nこれは非公式のファンプロジェクトです。本アプリおよびその制作者は、Comedy Central、Paramount、South Park Studios、Matt Stone、Trey Parker のいずれとも提携関係になく、承認や推奨も受けていません。\n\n本プロジェクトは番組への愛と敬意を込めて制作されました。著作権を侵害する意図はありません。';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get privacySettings => 'プライバシー設定';

  @override
  String get msgTooFar =>
      'Kenny はノルウェーの Tromsø で待ってるよ！\n北極圏行きの航空券を予約しよう！\nノルウェーから着信中…出る？\nここからじゃ Kenny にはあなたが見えない。\n遠すぎて、Kenny はあなたを伝説だと思ってる。\nまさかの展開：現地に行かないと始まらない。\nGPS：「本気で言ってる？」\nKenny：「じゃあここで待ってるよ…永遠に、たぶん。」\n歩いても行けるけど、おすすめはしない。\nKenny が待ちくたびれて凍えてるよ。';

  @override
  String get msgVeryFar =>
      'まだかなり遠いけど、その心意気やよし！\nたぶん…ノルウェーの近くにはいる？\nKenny があなたの気配を感じてる…わけない。\nマラソンランナーでももうバテてる距離。\nテレポートは検討した？\n景色のいいドライブが待ってるよ！\n近づいてる…地理的にはむしろ寒くなってるけど。\nKenny：「誰か来るの？もしもーし？」\n千里の道も…まだまだ千里。\nおやつを持っていこう。しばらくかかるよ。';

  @override
  String get msgFar =>
      '道のりは長いけど、行く価値あり！\n進み続ければ、いつかは着く！\nKenny はどこか上の方で待ってる…\n冒険にぴったりの距離！\nコーヒーでもどうぞ。まだまだ先は長い。\n北極の風があなたの名前を呼んでいる！\nKenny：「待てるよ。プラスチックだし。」\n道は合ってるよ！\nあと少しの丘…と山…とフィヨルド。\n足はこのためにある！\nハイキングで健康になろう。\nKenny はあなたの到着に向けてポーズを練習中。\n景色は絶対に裏切らない！\n冒険モード：起動';

  @override
  String get msgMediumFar =>
      'いい感じに進んでる！\nKenny がワクワクしてきた！\nいいね！その調子！\n走っても行ける…しばらくかかるけど。\n山の空気を感じてきた！\nKenny：「足音が聞こえる気がする！」\n着実に前進中！さすが！\n像が訪問者を待っている！\n軽い散歩…数時間の。\nKenny があなたのためにフードを磨いてる！\n正式に「この辺」に到着！\nローカルGPS：「近づいてる！」\nKenny はあなたの決意のにおいを感じてる。\nカウントダウン開始！';

  @override
  String get msgGettingCloser =>
      '近づいてきた…\nKenny がフォースの乱れを感じている！\nもうご近所だ！\nもうすぐ、そのまま進もう！\nラストスパートが近い！\nKenny：「Mmmph mmph!」（興奮してる）\nダッシュでも行ける！やめておいた方がいいけど。\n叫べば届きそうな距離！\n山はすぐそこ！\nKenny が小躍りしてる！\n14 kgのABS樹脂を感じられそう！\nいよいよ本番！\n伝説が待っている！\nラスボスエリア突入！\nKenny が期待で緊張してる！\nクエスト達成まであと少し！';

  @override
  String get msgPrettyClose =>
      'すごく近い！Kenny はすぐそば！\nもうほとんどご近所さん！\nあと少し歩くだけ！\nKenny：「スマホの音が聞こえる！」\nオレンジのパーカーが近い…\n金色のきらめきが見えるかも！\nもうすぐ自撮りタイム！\nKenny が決めポーズを準備中！\n石の輪が待っている！\nあの丘の向こう…たぶん。\n北極圏トレーニング中！\nKenny に心臓があったらドキドキしてるはず！\nその瞬間が近づいている！\nカメラのバッテリーを確認！\n最後のひと踏ん張り！';

  @override
  String get msgVeryClose =>
      'あたりを見回して！Kenny は近いよ！\nKenny にはもう見えてるかも！\n探し始めよう！\nオレンジの姿が待っている！\nもう着いたも同然！\nKenny：「こっちだよ！」\n石が見える？\n聖地は近い！\nシャッターチャンス到来！\nKenny が手を振ってる！（嘘、プラスチックだから）\nオレンジ色を見逃すな！\n謎が明らかになる！\nあなたは歴史を作っている！\n像は手の届くところに！\nKenny が全力で像のフリをしてる！\nもう触れられそう！';

  @override
  String get msgAlmostThere =>
      'めちゃくちゃ近い！\nKenny はすぐそこ！\nあと数歩！\nオレンジが見えた？！\n伝説はすぐそこだ！\nKenny：「MMMPH MMPH MMPH!」\n勝利は目前！\nクエストほぼ完了！\n14 kgの栄光が待っている！\n石の輪は見えた？\nKenny がハッピーダンス中！\n実績解除まであと少し！\n予言が成就する！\n最終アプローチ！\n最高の瞬間に備えよ！';

  @override
  String get msgSoClose =>
      'そこだ！\nKENNY は本当にすぐそこ！\n振り向いて！\n触れるよ！\nついにその時が来た！\nKenny：*興奮したプラスチック音*\nゴールが見えた！\n勝利のダンスタイム！\n伝説が目の前に立っている！\n14 kgの純粋なアート！\n写真を撮って！\n栄光に浸れ！\n見つけた！\nクエスト完了！\nKENNY も大満足！';

  @override
  String get msgYouMadeIt =>
      'もう着いたも同然！\nKenny をハグしよう！\n実績解除：KENNY 発見！\nやった！本当にやったね！\nKenny：「Mmmph!」（ようこそ！）\n石の輪があなたを歓迎！\n14 kgのABS樹脂の栄光！\n北極の Kenny を見つけた！\n今がその瞬間！\n謎の像がついに姿を現した！\n写真を撮りまくろう！\nKenny はあなたの熱意に感謝してる！\n北極の伝説ステータス：達成！\nあなたも物語の一部になった！\nKenny はずっと待ってたよ！\n旅の価値はあった！\n写真を撮るのを忘れずに！\nKenny：*うれしそうなこもった声*\n巡礼達成！\n伝説級！';
}
