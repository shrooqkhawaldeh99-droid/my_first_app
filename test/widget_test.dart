import 'dart:async';

import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

void main() {
  runApp(const JordanTourismApp());
}

// ==========================================
// إعدادات التطبيق
// ==========================================

const Color purple = Color(0xFF684CA0);
const Color beige = Color(0xFFFFF9E8);

const String youtubeVideoId = 'EtZciH32x2s';

class AppSettings extends ChangeNotifier {
  bool darkMode = false;
  bool arabic = true;
  double fontScale = 1.0;

  void toggleTheme() {
    darkMode = !darkMode;
    notifyListeners();
  }

  void toggleLanguage() {
    arabic = !arabic;
    notifyListeners();
  }

  void changeFont(double value) {
    fontScale = value;
    notifyListeners();
  }
}

final appSettings = AppSettings();

String tr(String ar, String en) {
  return appSettings.arabic ? ar : en;
}

double fs(double size) {
  return size * appSettings.fontScale;
}

// ==========================================
// التطبيق الرئيسي
// ==========================================

class JordanTourismApp extends StatelessWidget {
  const JordanTourismApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appSettings,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Tourism in Jordan',

          themeMode: appSettings.darkMode ? ThemeMode.dark : ThemeMode.light,

          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: purple,
              brightness: Brightness.light,
            ),
            scaffoldBackgroundColor: beige,
            appBarTheme: const AppBarTheme(
              backgroundColor: beige,
              foregroundColor: Color(0xFF302345),
              centerTitle: true,
              elevation: 0,
            ),
            cardTheme: CardThemeData(
              color: Colors.white,
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),

          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: purple,
              brightness: Brightness.dark,
            ),
            scaffoldBackgroundColor: const Color(0xFF171522),
            appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
          ),

          builder: (context, child) {
            return Directionality(
              textDirection: appSettings.arabic
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              child: child!,
            );
          },

          home: const HomePage(),
        );
      },
    );
  }
}

// ==========================================
// قالب متجاوب لجميع الصفحات
// ==========================================

class ResponsiveBody extends StatelessWidget {
  final Widget child;

  const ResponsiveBody({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double maxWidth = constraints.maxWidth > 950
            ? 950
            : constraints.maxWidth;

        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: SizedBox(width: double.infinity, child: child),
            ),
          ),
        );
      },
    );
  }
}

// ==========================================
// قالب الصفحات مع زر الرجوع
// ==========================================

class PageFrame extends StatelessWidget {
  final String title;
  final Widget child;

  const PageFrame({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: TextStyle(fontSize: fs(19), fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: tr('الإعدادات', 'Settings'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsPage()),
              );
            },
          ),
        ],
      ),

      body: SafeArea(child: ResponsiveBody(child: child)),

      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.only(bottom: 5),
        child: Center(
          child: TextButton.icon(
            onPressed: () {
              Navigator.maybePop(context);
            },
            icon: const Icon(Icons.arrow_back, size: 16),
            label: Text(tr('رجوع', 'Back'), style: TextStyle(fontSize: fs(13))),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// الصفحة الرئيسية
// ==========================================

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          tr('السياحة في الأردن', 'Tourism in Jordan'),
          style: TextStyle(fontSize: fs(21), fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsPage()),
              );
            },
          ),
        ],
      ),

      body: SafeArea(
        child: ResponsiveBody(
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  'assets/images/a8.jpg',
                  width: double.infinity,
                  height: 230,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) {
                    return Container(
                      height: 200,
                      color: purple,
                      child: const Icon(
                        Icons.landscape,
                        color: Colors.white,
                        size: 90,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 22),

              Text(
                tr(
                  'اكتشفي أجمل الأماكن السياحية في الأردن',
                  'Discover the most beautiful tourist places in Jordan',
                ),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: fs(26),
                  fontWeight: FontWeight.w900,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                tr(
                  'رحلة ممتعة لاكتشاف تاريخ الأردن وطبيعته الخلابة',
                  'An exciting journey through Jordan history and nature',
                ),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: fs(16), height: 1.6),
              ),

              const SizedBox(height: 25),

              HomeButton(
                title: tr(
                  'فيديو تعريفي عن السياحة في الأردن',
                  'Jordan Tourism Video',
                ),
                icon: Icons.play_circle_fill,
                onTap: () => navigate(context, const VideoPage()),
              ),

              HomeButton(
                title: tr('المعالم السياحية', 'Tourist Attractions'),
                icon: Icons.location_on,
                onTap: () => navigate(context, const PlacesPage()),
              ),

              HomeButton(
                title: tr('اختبر معلوماتك (Quiz)', 'Test Your Knowledge'),
                icon: Icons.quiz,
                onTap: () => navigate(context, const QuizPage()),
              ),

              HomeButton(
                title: tr('تقييم التطبيق', 'Rate The App'),
                icon: Icons.star,
                onTap: () => navigate(context, const RatingPage()),
              ),

              const SizedBox(height: 20),

              Image.asset(
                'assets/images/logo.webp',
                height: 120,
                errorBuilder: (_, __, ___) {
                  return const Icon(Icons.flag, size: 65, color: purple);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void navigate(BuildContext context, Widget page) {
  Navigator.push(context, MaterialPageRoute(builder: (_) => page));
}

// ==========================================
// أزرار الرئيسية
// ==========================================

class HomeButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const HomeButton({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: SizedBox(
        width: double.infinity,
        height: 65,
        child: ElevatedButton.icon(
          onPressed: onTap,
          icon: Icon(icon, color: Colors.white, size: 25),
          label: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: fs(17),
              fontWeight: FontWeight.w600,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: purple,
            foregroundColor: Colors.white,
            shape: const StadiumBorder(),
            elevation: 3,
          ),
        ),
      ),
    );
  }
}

// ==========================================
// صفحة الفيديو
// ==========================================

class VideoPage extends StatefulWidget {
  const VideoPage({super.key});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  late YoutubePlayerController controller;

  @override
  void initState() {
    super.initState();

    controller = YoutubePlayerController.fromVideoId(
      videoId: youtubeVideoId,
      autoPlay: true,
    );
  }

  @override
  void dispose() {
    controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: tr('فيديو السياحة في الأردن', 'Jordan Tourism Video'),

      child: Column(
        children: [
          const SizedBox(height: 20),

          YoutubePlayer(controller: controller, autoPlayWhenVisible: false),

          const SizedBox(height: 25),

          Text(
            tr(
              'شاهدي الفيديو وتعرّفي على جمال الأردن',
              'Watch and discover the beauty of Jordan',
            ),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: fs(20), fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 25),

          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    controller.pauseVideo();
                  },
                  icon: const Icon(Icons.pause),
                  label: Text(tr('إيقاف', 'Pause')),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(15),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    controller.playVideo();
                  },
                  icon: const Icon(Icons.play_arrow),
                  label: Text(tr('استمرار', 'Continue')),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(15),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// ==========================================
// بيانات المعالم السياحية
// ==========================================

class Place {
  final String arName;
  final String enName;
  final String image;
  final String arLocation;
  final String enLocation;
  final String arHistory;
  final String enHistory;
  final String arLandmarks;
  final String enLandmarks;
  final String arActivities;
  final String enActivities;
  final String arTips;
  final String enTips;
  final String arBestTime;
  final String enBestTime;

  const Place({
    required this.arName,
    required this.enName,
    required this.image,
    required this.arLocation,
    required this.enLocation,
    required this.arHistory,
    required this.enHistory,
    required this.arLandmarks,
    required this.enLandmarks,
    required this.arActivities,
    required this.enActivities,
    required this.arTips,
    required this.enTips,
    required this.arBestTime,
    required this.enBestTime,
  });

  String get name => tr(arName, enName);
  String get location => tr(arLocation, enLocation);
  String get history => tr(arHistory, enHistory);
  String get landmarks => tr(arLandmarks, enLandmarks);
  String get activities => tr(arActivities, enActivities);
  String get tips => tr(arTips, enTips);
  String get bestTime => tr(arBestTime, enBestTime);
}

// ==========================================
// المعلومات التفصيلية للمعالم
// ==========================================

const List<Place> jordanPlaces = [
  // البتراء
  Place(
    arName: 'البتراء',
    enName: 'Petra',
    image: 'assets/images/a1.jpg',

    arLocation: 'تقع مدينة البتراء في محافظة معان جنوب الأردن، وتبعد حوالي 240 كيلومتراً عن العاصمة عمّان. تقع بين الجبال الصخرية وتتميز بتكويناتها الجيولوجية الرائعة.',

    enLocation: 'Petra is located in Ma’an Governorate in southern Jordan, approximately 240 km from Amman. It is surrounded by mountains and remarkable rock formations.',

    arHistory: 'تُعد البتراء واحدة من أهم المدن الأثرية في العالم. كانت عاصمة مملكة الأنباط الذين اشتهروا بالتجارة والهندسة المعمارية ونحت المباني في الصخور. ازدهرت المدينة بسبب موقعها على طرق التجارة القديمة. أُدرجت على قائمة التراث العالمي لليونسكو عام 1985، وأصبحت من عجائب الدنيا السبع الجديدة عام 2007.',

    enHistory: 'Petra is one of the most important archaeological cities in the world. It was the capital of the Nabataean Kingdom. The Nabataeans were famous for trade, architecture and carving buildings into rocks. Petra became a UNESCO World Heritage Site in 1985 and one of the New Seven Wonders of the World in 2007.',

    arLandmarks:
        '• الخزنة: أشهر واجهة أثرية في البتراء\n\n'
        '• السيق: ممر صخري ضيق يؤدي إلى الخزنة\n\n'
        '• الدير: مبنى أثري ضخم منحوت في الصخر\n\n'
        '• المدرج النبطي: مسرح أثري منحوت في الجبل\n\n'
        '• المقابر الملكية: مجموعة من الواجهات الصخرية المميزة\n\n'
        '• شارع الواجهات: يضم مجموعة من المقابر المنحوتة',

    enLandmarks:
        '• The Treasury: Petra’s most famous monument\n\n'
        '• The Siq: A narrow rock passage leading to the Treasury\n\n'
        '• The Monastery: A huge rock-carved monument\n\n'
        '• The Nabataean Theatre: An ancient theatre carved into the mountain\n\n'
        '• Royal Tombs: Impressive rock-carved facades\n\n'
        '• Street of Facades: A collection of ancient tombs',

    arActivities:
        '• المشي في السيق واستكشاف الصخور\n\n'
        '• زيارة الخزنة والتقاط الصور\n\n'
        '• صعود الدرج للوصول إلى الدير\n\n'
        '• التعرف على الحضارة النبطية\n\n'
        '• شراء الهدايا التذكارية من المتاجر المحلية\n\n'
        '• الاستمتاع بالمناظر الجبلية',

    enActivities:
        '• Walking through the Siq\n\n'
        '• Visiting the Treasury and taking photographs\n\n'
        '• Hiking to the Monastery\n\n'
        '• Learning about Nabataean history\n\n'
        '• Shopping for local souvenirs\n\n'
        '• Enjoying mountain scenery',

    arTips:
        '• ارتداء أحذية مريحة للمشي\n\n'
        '• إحضار كمية كافية من الماء\n\n'
        '• استخدام واقي الشمس\n\n'
        '• تخصيص وقت كافٍ لزيارة الموقع\n\n'
        '• المحافظة على الآثار وعدم الكتابة عليها',

    enTips:
        '• Wear comfortable walking shoes\n\n'
        '• Bring enough drinking water\n\n'
        '• Use sunscreen\n\n'
        '• Allow enough time for the visit\n\n'
        '• Protect archaeological monuments',

    arBestTime: 'يُفضل زيارة البتراء خلال فصلي الربيع والخريف، عندما تكون درجات الحرارة معتدلة ومناسبة للمشي والاستكشاف.',

    enBestTime: 'Spring and autumn are ideal seasons to visit Petra because temperatures are moderate and suitable for walking.',
  ),

  // العقبة
  Place(
    arName: 'العقبة',
    enName: 'Aqaba',
    image: 'assets/images/a2.jpg',

    arLocation: 'تقع العقبة في أقصى جنوب الأردن على ساحل البحر الأحمر، وهي المنفذ البحري الوحيد للأردن. تتميز بموقعها الاستراتيجي وقربها من دول مجاورة.',

    enLocation: 'Aqaba is located in southern Jordan on the Red Sea coast. It is Jordan’s only seaport and has an important strategic location.',

    arHistory: 'تتمتع العقبة بتاريخ طويل بسبب موقعها التجاري والبحري. كانت محطة مهمة للقوافل التجارية والطرق البحرية عبر التاريخ. وتطورت في العصر الحديث لتصبح مركزاً اقتصادياً وسياحياً مهماً في الأردن.',

    enHistory: 'Aqaba has a long history because of its maritime and commercial location. It was an important stop for trade routes throughout history. Today, it is a major economic and tourism centre in Jordan.',

    arLandmarks:
        '• قلعة العقبة: قلعة تاريخية تعود إلى العصور الإسلامية\n\n'
        '• شاطئ الغندور: من أشهر الشواطئ العامة\n\n'
        '• متحف العقبة: يعرض قطعاً أثرية وتاريخية\n\n'
        '• ساحة الثورة العربية الكبرى\n\n'
        '• الشعاب المرجانية في البحر الأحمر\n\n'
        '• الميناء القديم والمناطق البحرية',

    enLandmarks:
        '• Aqaba Castle: A historic Islamic-era fortress\n\n'
        '• Al-Ghandour Beach: A popular public beach\n\n'
        '• Aqaba Archaeological Museum\n\n'
        '• Great Arab Revolt Plaza\n\n'
        '• Red Sea coral reefs\n\n'
        '• The old port and waterfront areas',

    arActivities:
        '• السباحة في البحر الأحمر\n\n'
        '• الغوص لمشاهدة الشعاب المرجانية\n\n'
        '• ركوب القوارب الزجاجية\n\n'
        '• ممارسة الرياضات المائية\n\n'
        '• زيارة الشواطئ والمنتجعات\n\n'
        '• التسوق وتناول المأكولات البحرية',

    enActivities:
        '• Swimming in the Red Sea\n\n'
        '• Diving and exploring coral reefs\n\n'
        '• Glass-bottom boat trips\n\n'
        '• Water sports\n\n'
        '• Visiting beaches and resorts\n\n'
        '• Shopping and enjoying seafood',

    arTips:
        '• استخدام واقي الشمس\n\n'
        '• المحافظة على البيئة البحرية\n\n'
        '• عدم لمس الشعاب المرجانية\n\n'
        '• استخدام معدات السلامة أثناء الغوص\n\n'
        '• اختيار الشواطئ المناسبة للعائلات',

    enTips:
        '• Use sunscreen\n\n'
        '• Protect the marine environment\n\n'
        '• Avoid touching coral reefs\n\n'
        '• Use proper safety equipment when diving\n\n'
        '• Choose suitable family beaches',

    arBestTime: 'يمكن زيارة العقبة طوال العام، ويُعد الربيع والخريف من الفترات المريحة للأنشطة البحرية.',

    enBestTime: 'Aqaba can be visited throughout the year. Spring and autumn are comfortable seasons for marine activities.',
  ),

  // جرش
  Place(
    arName: 'جرش',
    enName: 'Jerash',
    image: 'assets/images/a3.jpg',

    arLocation: 'تقع مدينة جرش في شمال الأردن، وتبعد حوالي 50 كيلومتراً عن العاصمة عمّان. تتميز بطبيعتها الخضراء وآثارها الرومانية القديمة.',

    enLocation: 'Jerash is located in northern Jordan, approximately 50 km from Amman. It is famous for its green landscapes and ancient Roman ruins.',

    arHistory: 'تُعد جرش من أفضل المدن الرومانية المحفوظة في منطقة الشرق الأوسط. ازدهرت خلال العصر الروماني وكانت جزءاً من اتحاد المدن العشر المعروف باسم الديكابولس. تضم المدينة شوارع وساحات ومعابد ومسارح أثرية تعكس تطور العمارة الرومانية.',

    enHistory: 'Jerash is one of the best-preserved Roman cities in the Middle East. It flourished during the Roman period and was part of the Decapolis league of cities. Its streets, plazas, temples and theatres demonstrate Roman architecture.',

    arLandmarks:
        '• قوس هادريان: قوس أثري ضخم\n\n'
        '• الساحة البيضاوية: ساحة واسعة تحيط بها الأعمدة\n\n'
        '• شارع الأعمدة: شارع أثري طويل\n\n'
        '• المسرح الجنوبي: مسرح روماني تاريخي\n\n'
        '• معبد أرتميس: من أهم المعابد الأثرية\n\n'
        '• النافورة العامة: بناء روماني مميز',

    enLandmarks:
        '• Hadrian’s Arch: A monumental ancient arch\n\n'
        '• Oval Plaza: A large plaza surrounded by columns\n\n'
        '• Colonnaded Street: An ancient street with columns\n\n'
        '• South Theatre: A historic Roman theatre\n\n'
        '• Temple of Artemis: An important ancient temple\n\n'
        '• Nymphaeum: A remarkable Roman public fountain',

    arActivities:
        '• التجول بين الآثار الرومانية\n\n'
        '• زيارة المسارح القديمة\n\n'
        '• التقاط الصور التذكارية\n\n'
        '• التعرف على التاريخ الروماني\n\n'
        '• حضور مهرجان جرش للثقافة والفنون عند إقامته\n\n'
        '• زيارة الأسواق والمناطق المحيطة',

    enActivities:
        '• Exploring Roman ruins\n\n'
        '• Visiting ancient theatres\n\n'
        '• Taking photographs\n\n'
        '• Learning about Roman history\n\n'
        '• Attending the Jerash Festival when held\n\n'
        '• Visiting nearby markets and areas',

    arTips:
        '• ارتداء أحذية مريحة\n\n'
        '• إحضار الماء\n\n'
        '• استخدام واقي الشمس\n\n'
        '• المحافظة على المواقع الأثرية\n\n'
        '• تخصيص عدة ساعات لاستكشاف الموقع',

    enTips:
        '• Wear comfortable shoes\n\n'
        '• Bring drinking water\n\n'
        '• Use sunscreen\n\n'
        '• Protect archaeological sites\n\n'
        '• Allow several hours for exploration',

    arBestTime: 'يُفضل زيارة جرش في الربيع والخريف، حيث يكون الطقس مناسباً للتجول بين الآثار.',

    enBestTime: 'Spring and autumn are ideal for visiting Jerash because the weather is suitable for exploring the ruins.',
  ),

  // البحر الميت
  Place(
    arName: 'البحر الميت',
    enName: 'Dead Sea',
    image: 'assets/images/a4.jpg',

    arLocation: 'يقع البحر الميت في غور الأردن، ويحده الأردن من الشرق وفلسطين من الغرب. يقع على ارتفاع منخفض جداً ويُعد أخفض منطقة مكشوفة على سطح اليابسة.',

    enLocation: 'The Dead Sea is located in the Jordan Valley, bordered by Jordan to the east and Palestine to the west. It lies at the lowest exposed land elevation on Earth.',

    arHistory: 'يتمتع البحر الميت بأهمية تاريخية وجغرافية كبيرة. عُرف منذ العصور القديمة بسبب ملوحة مياهه العالية وخصائصه الطبيعية. كما توجد في المنطقة مواقع تاريخية ودينية وأثرية مهمة، وتُعد من المناطق السياحية المعروفة في الأردن.',

    enHistory: 'The Dead Sea has great historical and geographical importance. It has been known since ancient times for its high salinity and natural features. The surrounding region also contains important historical and archaeological sites.',

    arLandmarks:
        '• الشواطئ السياحية: مناطق مخصصة للسباحة والاستجمام\n\n'
        '• المنتجعات والفنادق: تقدم خدمات سياحية متنوعة\n\n'
        '• جبل نيبو: موقع تاريخي قريب من المنطقة\n\n'
        '• المغطس: موقع ديني وتاريخي مهم\n\n'
        '• المحميات الطبيعية القريبة\n\n'
        '• المناطق الجبلية المطلة على البحر الميت',

    enLandmarks:
        '• Tourist beaches: Areas for swimming and relaxation\n\n'
        '• Resorts and hotels: Offering various tourist services\n\n'
        '• Mount Nebo: An important nearby historical site\n\n'
        '• Bethany Beyond the Jordan: A significant religious and historical site\n\n'
        '• Nearby nature reserves\n\n'
        '• Mountain viewpoints overlooking the Dead Sea',

    arActivities:
        '• تجربة الطفو على سطح الماء\n\n'
        '• الاستمتاع بالمنتجعات السياحية\n\n'
        '• الاسترخاء على الشواطئ\n\n'
        '• التقاط الصور للمناظر الطبيعية\n\n'
        '• زيارة المواقع التاريخية القريبة\n\n'
        '• الاستمتاع بالمناظر الجبلية',

    enActivities:
        '• Experiencing floating on the water\n\n'
        '• Enjoying tourist resorts\n\n'
        '• Relaxing on the beaches\n\n'
        '• Taking landscape photographs\n\n'
        '• Visiting nearby historical sites\n\n'
        '• Enjoying mountain scenery',

    arTips:
        '• تجنب دخول الماء إلى العينين\n\n'
        '• عدم شرب مياه البحر\n\n'
        '• عدم البقاء في الماء لفترات طويلة\n\n'
        '• الاستحمام بالماء العذب بعد السباحة\n\n'
        '• عدم السباحة عند وجود جروح مفتوحة\n\n'
        '• اتباع تعليمات السلامة في الشاطئ',

    enTips:
        '• Avoid getting water into your eyes\n\n'
        '• Never drink Dead Sea water\n\n'
        '• Avoid staying in the water for long periods\n\n'
        '• Rinse with fresh water after swimming\n\n'
        '• Avoid swimming with open wounds\n\n'
        '• Follow beach safety instructions',

    arBestTime: 'يُفضل زيارة البحر الميت خلال الربيع والخريف، ويمكن زيارته في الشتاء أيضاً بسبب اعتدال درجات الحرارة مقارنة بمناطق أخرى.',

    enBestTime: 'Spring and autumn are comfortable seasons to visit the Dead Sea. Winter can also be pleasant compared with other areas.',
  ),
];

// ==========================================
// صفحة المعالم السياحية
// ==========================================

class PlacesPage extends StatelessWidget {
  const PlacesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: tr('المعالم السياحية', 'Tourist Attractions'),

      child: Column(
        children: [
          Text(
            tr(
              'اكتشفي أجمل المعالم السياحية في الأردن',
              'Discover Jordan most beautiful attractions',
            ),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: fs(22), fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          LayoutBuilder(
            builder: (context, constraints) {
              int columns = constraints.maxWidth > 650 ? 2 : 1;

              double itemWidth =
                  (constraints.maxWidth - (columns - 1) * 14) / columns;

              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: jordanPlaces.map((place) {
                  return SizedBox(
                    width: itemWidth,
                    child: PlaceCard(place: place),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

// ==========================================
// بطاقة المعلم السياحي
// ==========================================

class PlaceCard extends StatelessWidget {
  final Place place;

  const PlaceCard({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          navigate(context, PlaceDetailsPage(place: place));
        },

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(
              place.image,
              height: 190,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) {
                return Container(
                  height: 190,
                  color: purple.withOpacity(0.15),
                  child: const Icon(Icons.landscape, size: 70, color: purple),
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      place.name,
                      style: TextStyle(
                        fontSize: fs(21),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const Icon(Icons.arrow_forward_ios, color: purple, size: 19),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// صفحة تفاصيل المعلم السياحي
// ==========================================

class PlaceDetailsPage extends StatelessWidget {
  final Place place;

  const PlaceDetailsPage({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: place.name,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              place.image,
              height: 280,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) {
                return const SizedBox(
                  height: 200,
                  child: Icon(Icons.landscape, size: 70),
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          Text(
            place.name,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: fs(29),
              fontWeight: FontWeight.w900,
              color: purple,
            ),
          ),

          const SizedBox(height: 20),

          InfoCard(
            title: tr('الموقع الجغرافي', 'Geographical Location'),
            icon: Icons.location_on,
            content: place.location,
          ),

          InfoCard(
            title: tr('التاريخ والأهمية', 'History and Importance'),
            icon: Icons.history_edu,
            content: place.history,
          ),

          InfoCard(
            title: tr('أهم المعالم', 'Main Landmarks'),
            icon: Icons.account_balance,
            content: place.landmarks,
          ),

          InfoCard(
            title: tr('الأنشطة السياحية', 'Tourist Activities'),
            icon: Icons.explore,
            content: place.activities,
          ),

          InfoCard(
            title: tr('نصائح للزوار', 'Visitor Tips'),
            icon: Icons.tips_and_updates,
            content: place.tips,
          ),

          InfoCard(
            title: tr('أفضل وقت للزيارة', 'Best Time to Visit'),
            icon: Icons.calendar_month,
            content: place.bestTime,
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: purple.withOpacity(0.12),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              tr(
                'الأردن أرض التاريخ والجمال، اكتشفي المزيد من كنوزه السياحية!',
                'Jordan is a land of history and beauty. Discover more of its treasures!',
              ),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: fs(17),
                fontWeight: FontWeight.bold,
                height: 1.7,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// بطاقات المعلومات
// ==========================================

class InfoCard extends StatelessWidget {
  final String title;
  final String content;
  final IconData icon;

  const InfoCard({
    super.key,
    required this.title,
    required this.content,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: purple, size: 25),

                const SizedBox(width: 10),

                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: fs(19),
                      fontWeight: FontWeight.w900,
                      color: purple,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(content, style: TextStyle(fontSize: fs(17), height: 1.9)),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// بيانات الاختبار
// ==========================================

class QuizQuestion {
  final String ar;
  final String en;
  final List<String> arOptions;
  final List<String> enOptions;
  final int answer;

  const QuizQuestion({
    required this.ar,
    required this.en,
    required this.arOptions,
    required this.enOptions,
    required this.answer,
  });

  String get question => tr(ar, en);

  List<String> get options {
    return appSettings.arabic ? arOptions : enOptions;
  }
}

const List<QuizQuestion> quizQuestions = [
  QuizQuestion(
    ar: 'ما اسم المدينة التي كانت عاصمة الأنباط؟',
    en: 'Which city was the capital of the Nabataeans?',
    arOptions: ['جرش', 'البتراء', 'العقبة', 'عمّان'],
    enOptions: ['Jerash', 'Petra', 'Aqaba', 'Amman'],
    answer: 1,
  ),

  QuizQuestion(
    ar: 'على أي بحر تطل مدينة العقبة؟',
    en: 'Which sea does Aqaba overlook?',
    arOptions: ['البحر المتوسط', 'البحر الأحمر', 'البحر الميت', 'بحر العرب'],
    enOptions: ['Mediterranean Sea', 'Red Sea', 'Dead Sea', 'Arabian Sea'],
    answer: 1,
  ),

  QuizQuestion(
    ar: 'بماذا تشتهر مدينة جرش؟',
    en: 'What is Jerash famous for?',
    arOptions: [
      'الآثار الرومانية',
      'الشعاب المرجانية',
      'الشواطئ الرملية',
      'المدن الحديثة',
    ],
    enOptions: ['Roman ruins', 'Coral reefs', 'Sandy beaches', 'Modern cities'],
    answer: 0,
  ),

  QuizQuestion(
    ar: 'ما الذي يميز مياه البحر الميت؟',
    en: 'What makes Dead Sea water special?',
    arOptions: [
      'انخفاض نسبة الأملاح',
      'ارتفاع نسبة الأملاح',
      'المياه المتجمدة',
      'المياه العذبة',
    ],
    enOptions: [
      'Low salt content',
      'High salt content',
      'Frozen water',
      'Fresh water',
    ],
    answer: 1,
  ),

  QuizQuestion(
    ar: 'ما اسم أشهر معلم في البتراء؟',
    en: 'What is the most famous landmark in Petra?',
    arOptions: ['قوس هادريان', 'الخزنة', 'معبد أرتميس', 'قلعة العقبة'],
    enOptions: [
      'Hadrian’s Arch',
      'The Treasury',
      'Temple of Artemis',
      'Aqaba Castle',
    ],
    answer: 1,
  ),
];

// ==========================================
// صفحة الاختبار
// ==========================================

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final AudioPlayer audioPlayer = AudioPlayer();

  Timer? timer;

  int questionIndex = 0;
  int secondsLeft = 20;
  int score = 0;

  int? selectedAnswer;

  bool answered = false;
  bool finished = false;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  // ========================================
  // العداد التنازلي
  // ========================================

  void startTimer() {
    timer?.cancel();

    secondsLeft = 20;

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted || answered || finished) {
        t.cancel();
        return;
      }

      if (secondsLeft <= 1) {
        t.cancel();

        setState(() {
          secondsLeft = 0;
        });

        answerQuestion(null);
      } else {
        setState(() {
          secondsLeft--;
        });
      }
    });
  }

  // ========================================
  // تشغيل الأصوات
  // ========================================

  Future<void> playAnswerSound(bool correct) async {
    try {
      await audioPlayer.stop();

      await audioPlayer.play(
        AssetSource(correct ? 'sounds/correct.wav' : 'sounds/wrong.wav'),
      );
    } catch (e) {
      debugPrint('Audio error: $e');
    }
  }

  // ========================================
  // اختيار الإجابة
  // ========================================

  Future<void> answerQuestion(int? index) async {
    if (answered || finished) return;

    timer?.cancel();

    final correct = index == quizQuestions[questionIndex].answer;

    setState(() {
      answered = true;
      selectedAnswer = index;

      if (correct) {
        score++;
      }
    });

    await playAnswerSound(correct);

    await Future.delayed(const Duration(milliseconds: 1300));

    if (!mounted) return;

    if (questionIndex == quizQuestions.length - 1) {
      setState(() {
        finished = true;
      });
    } else {
      setState(() {
        questionIndex++;
        selectedAnswer = null;
        answered = false;
      });

      startTimer();
    }
  }

  // ========================================
  // إعادة الاختبار
  // ========================================

  void restartQuiz() {
    timer?.cancel();

    setState(() {
      questionIndex = 0;
      secondsLeft = 20;
      score = 0;
      selectedAnswer = null;
      answered = false;
      finished = false;
    });

    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: tr('اختبر معلوماتك', 'Knowledge Quiz'),

      child: finished ? buildResult() : buildQuestion(),
    );
  }

  // ========================================
  // عرض السؤال
  // ========================================

  Widget buildQuestion() {
    final question = quizQuestions[questionIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 15),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                tr(
                  'السؤال ${questionIndex + 1} من ${quizQuestions.length}',
                  'Question ${questionIndex + 1} of ${quizQuestions.length}',
                ),
                style: TextStyle(fontSize: fs(17), fontWeight: FontWeight.bold),
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: secondsLeft <= 5 ? Colors.red : purple,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text(
                '00:${secondsLeft.toString().padLeft(2, '0')}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        LinearProgressIndicator(
          value: (questionIndex + 1) / quizQuestions.length,
          minHeight: 9,
          color: purple,
          borderRadius: BorderRadius.circular(20),
        ),

        const SizedBox(height: 35),

        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: purple.withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            question.question,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: fs(23),
              fontWeight: FontWeight.w900,
              height: 1.6,
            ),
          ),
        ),

        const SizedBox(height: 25),

        ...List.generate(question.options.length, (index) {
          final isCorrect = index == question.answer;

          final isSelected = selectedAnswer == index;

          Color buttonColor = Theme.of(context)
              .colorScheme
              .surfaceContainerHighest;

          Color textColor = Theme.of(context).colorScheme.onSurface;

          if (answered && isCorrect) {
            buttonColor = Colors.green;
            textColor = Colors.white;
          } else if (answered && isSelected && !isCorrect) {
            buttonColor = Colors.red;
            textColor = Colors.white;
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: answered ? null : () => answerQuestion(index),

                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  foregroundColor: textColor,
                  disabledBackgroundColor: buttonColor,
                  disabledForegroundColor: textColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 20,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                child: Text(
                  question.options[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: fs(18),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        }),

        if (answered)
          Container(
            margin: const EdgeInsets.only(top: 12),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: selectedAnswer == question.answer
                  ? Colors.green.withOpacity(0.12)
                  : Colors.red.withOpacity(0.12),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              selectedAnswer == null
                  ? tr(
                      'انتهى الوقت! لم تختاري إجابة',
                      'Time is up! No answer selected',
                    )
                  : selectedAnswer == question.answer
                  ? tr('إجابة صحيحة! أحسنتِ 🎉', 'Correct answer! Well done 🎉')
                  : tr(
                      'إجابة خاطئة، حاولي مرة أخرى',
                      'Wrong answer. Keep trying',
                    ),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: fs(18),
                fontWeight: FontWeight.bold,
                color: selectedAnswer == question.answer
                    ? Colors.green
                    : Colors.red,
              ),
            ),
          ),

        const SizedBox(height: 25),
      ],
    );
  }

  // ========================================
  // النتيجة النهائية
  // ========================================

  Widget buildResult() {
    double percentage = (score / quizQuestions.length) * 100;

    return Column(
      children: [
        const SizedBox(height: 35),

        const Icon(Icons.emoji_events, color: Colors.amber, size: 110),

        const SizedBox(height: 20),

        Text(
          tr('انتهى الاختبار!', 'Quiz Completed!'),
          style: TextStyle(fontSize: fs(28), fontWeight: FontWeight.w900),
        ),

        const SizedBox(height: 25),

        Container(
          width: 210,
          height: 210,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: purple.withOpacity(0.12),
            border: Border.all(color: purple, width: 5),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$score / ${quizQuestions.length}',
                style: TextStyle(
                  fontSize: fs(38),
                  fontWeight: FontWeight.w900,
                  color: purple,
                ),
              ),

              Text(
                '${percentage.toStringAsFixed(0)}%',
                style: TextStyle(fontSize: fs(21), fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),

        const SizedBox(height: 25),

        Text(
          score == 5
              ? tr(
                  'ممتاز! إجاباتك كلها صحيحة 👏',
                  'Excellent! All answers are correct 👏',
                )
              : score >= 3
              ? tr(
                  'أحسنتِ! لديك معلومات جيدة',
                  'Well done! You have good knowledge',
                )
              : tr(
                  'حاولي مرة أخرى لتطوير معلوماتك',
                  'Try again to improve your knowledge',
                ),
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: fs(20), fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 30),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: restartQuiz,
            icon: const Icon(Icons.refresh),
            label: Text(tr('إعادة الاختبار', 'Try Again')),
            style: ElevatedButton.styleFrom(
              backgroundColor: purple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.all(16),
            ),
          ),
        ),
      ],
    );
  }
}

// ==========================================
// صفحة تقييم التطبيق
// ==========================================

class RatingPage extends StatefulWidget {
  const RatingPage({super.key});

  @override
  State<RatingPage> createState() => _RatingPageState();
}

class _RatingPageState extends State<RatingPage> {
  int rating = 0;
  bool submitted = false;

  final AudioPlayer audioPlayer = AudioPlayer();

  Future<void> submitRating() async {
    if (rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            tr('اختاري عدد النجوم أولاً', 'Please select your rating first'),
          ),
        ),
      );
      return;
    }

    setState(() {
      submitted = true;
    });

    try {
      await audioPlayer.play(AssetSource('sounds/applause.wav'));
    } catch (e) {
      debugPrint('Rating audio error: $e');
    }
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: tr('تقييم التطبيق', 'Rate The App'),

      child: Column(
        children: [
          const SizedBox(height: 30),

          const Icon(Icons.rate_review, size: 100, color: purple),

          const SizedBox(height: 20),

          Text(
            tr(
              'ما رأيك بتطبيق السياحة في الأردن؟',
              'What do you think of the Jordan Tourism app?',
            ),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: fs(22), fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 30),

          Wrap(
            alignment: WrapAlignment.center,
            children: List.generate(5, (index) {
              return IconButton(
                iconSize: 45,
                onPressed: submitted
                    ? null
                    : () {
                        setState(() {
                          rating = index + 1;
                        });
                      },
                icon: Icon(
                  index < rating ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                ),
              );
            }),
          ),

          const SizedBox(height: 25),

          if (!submitted)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: submitRating,
                style: ElevatedButton.styleFrom(
                  backgroundColor: purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
                child: Text(
                  tr('إرسال التقييم', 'Submit Rating'),
                  style: TextStyle(fontSize: fs(18)),
                ),
              ),
            )
          else
            Column(
              children: [
                const Icon(Icons.favorite, color: Colors.pink, size: 65),

                const SizedBox(height: 15),

                Text(
                  tr(
                    'شكراً لتقييمك! نقدر رأيك ودعمك ❤️',
                    'Thank you for your rating! We appreciate your support ❤️',
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: fs(21),
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                    height: 1.7,
                  ),
                ),

                const SizedBox(height: 15),

                Text('👏 👏 👏', style: TextStyle(fontSize: fs(40))),
              ],
            ),
        ],
      ),
    );
  }
}

// ==========================================
// إعدادات إمكانية الوصول
// ==========================================

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: tr('إمكانية الوصول', 'Accessibility'),

      child: AnimatedBuilder(
        animation: appSettings,
        builder: (context, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),

              Card(
                child: SwitchListTile(
                  secondary: const Icon(Icons.dark_mode, color: purple),

                  title: Text(
                    tr('الوضع الداكن', 'Dark Mode'),
                    style: TextStyle(
                      fontSize: fs(19),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Text(
                    tr('تفعيل المظهر الليلي للتطبيق', 'Enable dark appearance'),
                  ),

                  value: appSettings.darkMode,

                  onChanged: (_) {
                    appSettings.toggleTheme();
                  },
                ),
              ),

              const SizedBox(height: 15),

              Card(
                child: ListTile(
                  leading: const Icon(Icons.language, color: purple),

                  title: Text(
                    tr('لغة التطبيق', 'Application Language'),
                    style: TextStyle(
                      fontSize: fs(19),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Text(appSettings.arabic ? 'العربية' : 'English'),

                  trailing: ElevatedButton(
                    onPressed: () {
                      appSettings.toggleLanguage();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: purple,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(tr('English', 'العربية')),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.text_fields, color: purple),

                          const SizedBox(width: 10),

                          Text(
                            tr('حجم الخط', 'Font Size'),
                            style: TextStyle(
                              fontSize: fs(19),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      Slider(
                        value: appSettings.fontScale,
                        min: 0.8,
                        max: 1.5,
                        divisions: 7,
                        activeColor: purple,
                        label: '${(appSettings.fontScale * 100).round()}%',
                        onChanged: appSettings.changeFont,
                      ),

                      Center(
                        child: Text(
                          '${(appSettings.fontScale * 100).round()}%',
                          style: TextStyle(
                            fontSize: fs(19),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      Center(
                        child: Text(
                          tr('مثال على حجم الخط', 'Font size example'),
                          style: TextStyle(
                            fontSize: fs(22),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            onPressed: () {
                              appSettings.changeFont(
                                (appSettings.fontScale - 0.1).clamp(0.8, 1.5),
                              );
                            },
                            icon: const Icon(
                              Icons.remove_circle,
                              color: purple,
                              size: 32,
                            ),
                          ),

                          const SizedBox(width: 20),

                          IconButton(
                            onPressed: () {
                              appSettings.changeFont(
                                (appSettings.fontScale + 0.1).clamp(0.8, 1.5),
                              );
                            },
                            icon: const Icon(
                              Icons.add_circle,
                              color: purple,
                              size: 32,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              OutlinedButton.icon(
                onPressed: () {
                  appSettings.changeFont(1.0);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        tr(
                          'تمت إعادة حجم الخط الافتراضي',
                          'Default font size restored',
                        ),
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.restart_alt),
                label: Text(
                  tr('إعادة الإعدادات الافتراضية للخط', 'Reset Font Size'),
                ),
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: purple.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  tr(
                    'تم تصميم التطبيق لدعم سهولة الوصول من خلال تغيير الألوان وحجم النص واللغة بما يناسب احتياجات المستخدم.',
                    'The application supports accessibility through theme, text size and language settings.',
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: fs(16), height: 1.8),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
