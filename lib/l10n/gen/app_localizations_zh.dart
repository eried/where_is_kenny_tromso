// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Kenny 在哪儿？';

  @override
  String get navDistance => '距离';

  @override
  String get navSounds => '音效';

  @override
  String get navModel => '3D 模型';

  @override
  String get distanceTitle => '与 Kenny 的距离';

  @override
  String get loadingMessages =>
      'Mmmph mmph mmmph!\nKenny 在哪儿？\n我的天，Kenny 去哪儿了？！\nKenny？KENNY！\n正在寻找金色雕像……\n正在搜索闷声闷气的声音……';

  @override
  String get gpsAccuracyTitle => 'GPS 精度';

  @override
  String gpsCurrentAccuracy(String meters) {
    return '当前精度：$meters 米';
  }

  @override
  String get accuracyExcellent => '极佳';

  @override
  String get accuracyGood => '良好';

  @override
  String get accuracyPoor => '较差';

  @override
  String get gpsExcellentText => 'GPS 信号极佳！距离读数非常准确。';

  @override
  String get gpsGoodText => 'GPS 信号良好。距离可能有几米误差。';

  @override
  String get gpsPoorText => 'GPS 信号较弱。请移动到开阔处以提高精度。';

  @override
  String get compassTitle => '指南针';

  @override
  String compassAccuracy(String degrees) {
    return '指南针精度：±$degrees°';
  }

  @override
  String get compassAccuracyUnknown => '指南针精度：未知';

  @override
  String get compassGoodText => '良好：距离周围的箭头直接指向 Kenny。';

  @override
  String get compassCalibrateText => '目前不够准确。请远离汽车和金属，把手机按“8”字形晃动几次。';

  @override
  String get gotIt => '知道了';

  @override
  String get errorGpsOffTitle => 'GPS 已关闭';

  @override
  String get errorGpsOffText => '开启定位才能找到 Kenny';

  @override
  String get errorPermissionTitle => '需要位置权限';

  @override
  String get errorPermissionText => '我们需要位置权限来定位 Kenny';

  @override
  String get errorBlockedTitle => '位置权限已被拒绝';

  @override
  String get errorBlockedText => '请在设置中授予位置权限';

  @override
  String get errorReducedTitle => '需要精确位置';

  @override
  String get errorReducedText => '开启精确位置以获得准确距离';

  @override
  String get actionEnableGps => '开启 GPS';

  @override
  String get actionGrantPermission => '授予权限';

  @override
  String get actionOpenSettings => '打开设置';

  @override
  String get actionCheckAgain => '重新检查';

  @override
  String get unitMetric => '公制';

  @override
  String get unitImperial => '英制';

  @override
  String get accuracyLabel => '精度（米）';

  @override
  String get soundOn => '声音：开';

  @override
  String get soundOff => '声音：关';

  @override
  String get tooFarTitle => '你离得太远了！';

  @override
  String get tooFarSubtitle => '快来挪威吧';

  @override
  String get youFoundKenny => '你找到 KENNY 了！';

  @override
  String get cardinals => '北,东北,东,东南,南,西南,西,西北';

  @override
  String compassKennyIsTo(String direction) {
    return 'Kenny 在$direction方';
  }

  @override
  String compassStraightAhead(String direction) {
    return '正前方 · $direction';
  }

  @override
  String compassTurnRight(int degrees, String direction) {
    return '右转 $degrees° · $direction';
  }

  @override
  String compassTurnLeft(int degrees, String direction) {
    return '左转 $degrees° · $direction';
  }

  @override
  String compassSemantics(String caption) {
    return 'Kenny 的方向：$caption';
  }

  @override
  String get warmer => '越来越近！';

  @override
  String get colder => '越来越远…';

  @override
  String get cardTitle => '我找到 KENNY 了！';

  @override
  String cardVisit(String date, int count) {
    return '$date · 第 $count 次到访';
  }

  @override
  String get takeSelfie => '自拍';

  @override
  String get share => '分享';

  @override
  String get close => '关闭';

  @override
  String get hashtagsHint => '分享时会自动复制话题标签，粘贴到你的帖子里即可';

  @override
  String shareError(String error) {
    return '无法分享：$error';
  }

  @override
  String get shareCaption => '我在 Tromsø 的 Finnlandsfjellet 找到了 Kenny！🧡';

  @override
  String get modelParts => '部件';

  @override
  String get modelWireframe => '线框';

  @override
  String modelPrintedIn(String material) {
    return '使用 $material 打印';
  }

  @override
  String get aboutTitle => '关于 Kenny';

  @override
  String get revealTitle => '显示位置？';

  @override
  String get revealBody =>
      '确定要查看 Kenny 的确切位置吗？\n\n亲自在 Finnlandsfjellet 把他找出来，才是最大的乐趣！';

  @override
  String get keepHidden => '继续保密';

  @override
  String get reveal => '显示';

  @override
  String get statueTitle => 'Kenny 雕像';

  @override
  String get statueSubtitle => 'Finnlandsfjellet, Tromsø, 挪威';

  @override
  String get mysteryTitle => '山上的谜团';

  @override
  String get mysteryBody =>
      '2025 年 7 月，在挪威 Tromsø 的 Finnlandsfjellet 山上，徒步者发现了一件不寻常的东西：一座金铜色的雕像，矗立在一圈精心摆放的石头中间。\n\nAina Wikestad Sundfær（52 岁）正带着狗徒步，忽然在空旷的山野中看到了闪闪发光的东西。起初她以为那是一尊佛像或某种宗教人物。但被遮住的脸和标志性的兜帽揭示了真相：那是 South Park（南方公园）里的 Kenny McCormick！\n\n这次神秘现身登上了挪威全国新闻，成为北挪威的夏日轰动事件。';

  @override
  String get artistTitle => '雕像背后的艺术家';

  @override
  String get artistBody =>
      '随着艺术家本人站出来，谜团终于揭开。雕像的作者是 Erwin Ried，一位住在 Tromsø 的智利软件工程师。\n\n当地报纸发现了一篇关于雕像制作过程的 Reddit 旧帖，Kenny 只好比计划更早地“公开身份”。这篇帖子意外引发了一场文化分歧：美国人批评在原始自然中放置雕像，而挪威人则热情地接纳了它。一些挪威人甚至认为 Kenny “beriker naturen”（丰富了自然），为山景增添了特色。\n\n被问到为什么选择 Kenny 时，Erwin 解释说：\n“South Park 是我最喜欢的剧！我觉得 Kenny 和 Tromsø 很配。他会爱上这里的雪、北极光（nordlys）等等。”\n\nErwin 和朋友 Cristophe Dierick 一起，把这座 14 公斤重的 Kenny 雕塑扛上了 Finnlandsfjellet。';

  @override
  String get creationTitle => '制作过程';

  @override
  String get creationBody =>
      '这可不是一座普通的雕像，而是热爱与工程的结晶：\n\n• 14 公斤 ABS 塑料\n• 历时两周 3D 打印\n• 分成多个部件打印\n• 无数小时的组装和粘合\n• 耐候结构\n• 由两个人扛上山\n\n这座雕像专为承受严酷的北极环境而设计，从冰封的寒冬到极昼的夏天都不怕。\n\n3D 模型和打印详情请见下方的“致谢”部分。';

  @override
  String get locationTitle => '位置';

  @override
  String get revealLocation => '显示位置';

  @override
  String get kennysLocation => 'Kenny 的位置';

  @override
  String get latitude => '纬度';

  @override
  String get longitude => '经度';

  @override
  String get altitude => '海拔';

  @override
  String altitudeValue(String meters) {
    return '$meters 米';
  }

  @override
  String get tapToOpenMaps => '点击在地图中打开';

  @override
  String get officialTitle => '官方回应';

  @override
  String get officialBody =>
      'Tromsø 市政府户外休闲顾问 Henrik Romsaas 对 Nordlys 报表示：\n\n“Kenny 并没有获得在 Finnlandsfjellet ‘居住’的许可。不过，只要它不造成污染、不对他人构成危险、也不妨碍通行，我认为它可以一直待在那里，直到有人另作决定。”';

  @override
  String get whyTitle => '为什么是 Kenny？';

  @override
  String get whyBody =>
      '\"Oh my God, they placed Kenny!\"\n\nKenny McCormick 以含糊不清的说话方式（因为兜帽）、几乎每集都会死掉的悲惨命运，以及那句不朽的名台词而闻名：\"Oh my God, they killed Kenny! You bastard!\"\n\n选择 Kenny，代表着幽默、坚韧，以及在美丽偏远之地偶遇荒诞之物的意外惊喜。';

  @override
  String get newsTitle => '新闻报道';

  @override
  String get tagTitle => '在网上标记 Kenny';

  @override
  String get hashtagsCopied => '话题标签已复制到剪贴板！';

  @override
  String get tapToCopyHashtags => '点击复制所有话题标签';

  @override
  String get visitTitle => '拜访 Kenny';

  @override
  String get visitBody =>
      'Kenny 在等你！无论你是 South Park 粉丝、徒步爱好者，还是喜欢创意艺术装置的人，去见 Kenny 的这趟旅程都值得。\n\n别忘了：\n• 和 Kenny 合个影\n• 保持石圈原样，别弄乱\n• 不留痕迹（脚印除外）\n• 在网上分享你的到访！';

  @override
  String get creditsTitle => '致谢';

  @override
  String get creditAppStatue => '应用和雕像';

  @override
  String get credit3dModel => '3D 模型';

  @override
  String get creditPrintedOn => '打印设备';

  @override
  String get creditSounds => '音效';

  @override
  String get disclaimerTitle => '免责声明';

  @override
  String get disclaimerBody =>
      'South Park、Kenny McCormick 及所有相关角色和元素均为 Comedy Central / Paramount Global 的商标。\n\n这是一个非官方的粉丝项目。本应用及其作者与 Comedy Central、Paramount、South Park Studios、Matt Stone 或 Trey Parker 均无任何关联，也未获得其授权或认可。\n\n本项目出于对该剧的热爱与尊重而制作，无意侵犯任何版权。';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get privacySettings => '隐私设置';

  @override
  String get msgTooFar =>
      'Kenny 在挪威 Tromsø 等你！\n是时候订一张飞往北极圈的机票了！\n挪威来电……你要接吗？\n从这儿 Kenny 根本看不见你。\n你离得太远，Kenny 以为你只是个传说。\n剧情反转：你得真的出发才行。\nGPS：“你是认真的吗？”\nKenny：“那我就在这儿等着……大概要等到天荒地老吧。”\n走过去也不是不行，但我不建议。\nKenny 等你等得都快冻僵了。';

  @override
  String get msgVeryFar =>
      '还是挺远的，但至少你在努力！\n你大概……在挪威附近？\nKenny 几乎能感觉到你的存在……才怪。\n马拉松选手到这儿也该累了。\n考虑过瞬间移动吗？\n一段风景优美的旅程在等着你！\n离 Kenny 越来越近……离暖气越来越远。\nKenny：“有人要来吗？喂？”\n千里之行，始于足下……然后还有好几个千里。\n带点零食吧，这得花上一阵子。';

  @override
  String get msgFar =>
      '路还很长，但值得！\n继续前进，你终会到达！\nKenny 就在上面某个地方等着……\n完美的冒险距离！\n来杯咖啡吧，还有很长的路要走。\n北极的风在呼唤你的名字！\nKenny：“我可以等，反正我是塑料做的。”\n方向没错！\n再翻几座小山……还有大山……还有峡湾。\n腿就是用来干这个的！\n徒步健身，有益无害。\nKenny 正在为你的到来练习姿势。\n风景一定不会让你失望！\n冒险模式：已启动';

  @override
  String get msgMediumFar =>
      '有进展了！\nKenny 开始兴奋了！\n不错！继续加油！\n跑过去也行……就是得跑一阵子。\n已经能闻到山里的空气了！\nKenny：“我好像听到脚步声了！”\n有进步，好样的！\n雕像在等待它的访客！\n轻快散步……走上几个小时。\nKenny 正在为你擦亮他的兜帽！\n你已经正式进入“附近”范围！\n本地 GPS：“越来越近了！”\nKenny 几乎能闻到你的决心。\n倒计时开始！';

  @override
  String get msgGettingCloser =>
      '越来越近了……\nKenny 感受到了原力的扰动！\n你已经到附近了！\n不远了，继续走！\n最后一段路就要到了！\nKenny：“Mmmph mmph!”（这是兴奋）\n你都能冲刺过去了！别真冲，但你可以。\n快到喊一声就能听见的距离了！\n山就在眼前！\nKenny 高兴得手舞足蹈！\n你几乎能感受到那 14 公斤的 ABS 塑料了！\n来真的了！\n传奇在等你！\n最终 Boss 区域！\nKenny 期待得都紧张了！\n你的任务即将完成！';

  @override
  String get msgPrettyClose =>
      '好近！Kenny 就在附近！\n你们几乎是邻居了！\n只要再走一小段！\nKenny：“我听到你的手机了！”\n那件橙色连帽大衣就在附近……\n你可能会看到一抹金光！\n快到自拍时间了！\nKenny 正在摆出他最好的姿势！\n石圈在等着你！\n就在那座小山后面……大概吧。\n来一场北极健身！\n如果 Kenny 有心脏，现在一定跳得飞快！\n那一刻就要来了！\n检查一下相机电量！\n最后冲刺阶段！';

  @override
  String get msgVeryClose =>
      '四处看看，Kenny 就在附近！\nKenny 可能已经看到你了！\n开始找吧！\n橙色身影在等你！\n你基本上已经到了！\nKenny：“这边！”\n看到石头了吗？\n圣地就在附近！\n拍照机会即将到来！\nKenny 在挥手！（其实没有，他是塑料的）\n睁大眼睛找橙色！\n谜底即将揭晓！\n你正在创造历史！\n雕像触手可及！\nKenny 正在全力扮演一座雕像！\n几乎伸手就能碰到了！';

  @override
  String get msgAlmostThere =>
      '你离得超级近！\nKenny 就在那儿！\n再走几步！\n看到橙色了吗？！\n传奇就在眼前！\nKenny：“MMMPH MMPH MMPH!”\n胜利在望！\n你的任务快完成了！\n14 公斤的荣耀在等你！\n看到石圈了吗？\nKenny 开心得跳起舞来！\n成就即将解锁！\n预言即将应验！\n终点就在前方！\n准备迎接震撼吧！';

  @override
  String get msgSoClose =>
      '就在那儿！\nKENNY 真的就在那儿！\n转过身！\n你能摸到他了！\n就是现在！\nKenny：*兴奋的塑料声*\n目标已出现！\n胜利之舞时间！\n传奇就站在你面前！\n14 公斤的纯粹艺术！\n快拍照！\n沐浴荣耀吧！\n你找到他了！\n任务完成！\nKENNY 点赞！';

  @override
  String get msgYouMadeIt =>
      '你基本上已经到了！\n给 Kenny 一个拥抱！\n成就解锁：找到 KENNY！\n你做到了！你真的做到了！\nKenny：“Mmmph!”（欢迎！）\n石圈欢迎你！\n14 公斤 ABS 塑料的荣耀！\n你找到了北极 Kenny！\n就是这一刻！\n神秘雕像现身了！\n把能拍的照片全拍了！\nKenny 很感激你的坚持！\n北极传奇身份：已达成！\n你现在也是这个故事的一部分了！\nKenny 一直在等你！\n这趟旅程值了！\n别忘了拍照！\nKenny：*开心的闷声*\n你完成了朝圣之旅！\n传奇！';
}
