import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

void main() {
  runApp(const JordanApp());
}

// ==================================================
// الألوان الرئيسية
// ==================================================

const Color purple = Color(0xFF684CA0);
const Color red = Color(0xFFE53935);
const Color green = Color(0xFF2E9D58);
const Color beige = Color(0xFFFFF9E8);

// ==================================================
// الإعدادات وإمكانية الوصول
// ==================================================

class Settings extends ChangeNotifier {
  bool dark = false;
  bool arabic = true;
  double fontSize = 1.0;

  void changeTheme() {
    dark = !dark;
    notifyListeners();
  }

  void changeLanguage() {
    arabic = !arabic;
    notifyListeners();
  }

  void changeFont(double value) {
    fontSize = value;
    notifyListeners();
  }
}

final settings = Settings();

String tr(String ar, String en) => settings.arabic ? ar : en;

double fs(double size) => size * settings.fontSize;

// ==================================================
// التطبيق الرئيسي
// ==================================================

class JordanApp extends StatelessWidget {
  const JordanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: settings,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Tourism in Jordan',

          themeMode: settings.dark ? ThemeMode.dark : ThemeMode.light,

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
            ),
          ),

          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: purple,
              brightness: Brightness.dark,
            ),
            scaffoldBackgroundColor: const Color(0xFF171522),
          ),

          builder: (context, child) {
            return Directionality(
              textDirection: settings.arabic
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

// ==================================================
// صفحة عامة لجميع الصفحات الداخلية
// فيها Scrollbar وزر رجوع
// ==================================================

class AppPage extends StatefulWidget {
  final String title;
  final Widget child;

  const AppPage({super.key, required this.title, required this.child});

  @override
  State<AppPage> createState() => _AppPageState();
}

class _AppPageState extends State<AppPage> {
  final ScrollController scrollController = ScrollController();

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: TextStyle(fontSize: fs(20), fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              openPage(context, const SettingsPage());
            },
          ),
        ],
      ),

      body: SafeArea(
        child: Scrollbar(
          controller: scrollController,
          thumbVisibility: true,
          thickness: 7,
          radius: const Radius.circular(20),

          child: SingleChildScrollView(
            controller: scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),

            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: SizedBox(width: double.infinity, child: widget.child),
              ),
            ),
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: SizedBox(
          height: 48,
          child: TextButton.icon(
            onPressed: () {
              Navigator.maybePop(context);
            },
            icon: const Icon(Icons.arrow_back),
            label: Text(tr('رجوع', 'Back')),
          ),
        ),
      ),
    );
  }
}

// ==================================================
// الصفحة الرئيسية
// ==================================================

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController scrollController = ScrollController();

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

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
              openPage(context, const SettingsPage());
            },
          ),
        ],
      ),

      body: SafeArea(
        child: Scrollbar(
          controller: scrollController,
          thumbVisibility: true,
          thickness: 7,

          child: SingleChildScrollView(
            controller: scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),

            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 850),

                child: Column(
                  children: [
                    // =================================
                    // تغيير صورة الصفحة الرئيسية
                    // غيري الصورة a8.jpg
                    // =================================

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

                    const SizedBox(height: 25),

                    Text(
                      tr(
                        'اكتشفي أجمل الأماكن السياحية في الأردن',
                        'Discover the most beautiful places in Jordan',
                      ),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: fs(27),
                        fontWeight: FontWeight.w900,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 30),

                    HomeButton(
                      title: tr(
                        'فيديو تعريفي عن السياحة في الأردن',
                        'Jordan Tourism Video',
                      ),
                      onTap: () {
                        openPage(context, const VideoPage());
                      },
                    ),

                    HomeButton(
                      title: tr('المعالم السياحية', 'Tourist Attractions'),
                      onTap: () {
                        openPage(context, const PlacesPage());
                      },
                    ),

                    HomeButton(
                      title: tr('اختبر معلوماتك (Quiz)', 'Test Your Knowledge'),
                      onTap: () {
                        openPage(context, const QuizPage());
                      },
                    ),

                    HomeButton(
                      title: tr('تقييم التطبيق', 'Rate The App'),
                      onTap: () {
                        openPage(context, const RatingPage());
                      },
                    ),

                    const SizedBox(height: 30),

                    // تغيير شعار التطبيق من هنا
                    Image.asset(
                      'assets/images/logo.webp',
                      height: 120,
                      errorBuilder: (_, __, ___) {
                        return const Icon(Icons.flag, color: purple, size: 75);
                      },
                    ),

                    const SizedBox(height: 20),

                    Text(
                      tr(
                        'الأردن أرض الحضارة والجمال',
                        'Jordan, Land of Beauty and History',
                      ),
                      style: TextStyle(
                        fontSize: fs(18),
                        fontWeight: FontWeight.bold,
                        color: purple,
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextButton.icon(
                      onPressed: () {
                        SystemNavigator.pop();
                      },
                      icon: const Icon(Icons.exit_to_app),
                      label: Text(tr('خروج من التطبيق', 'Exit Application')),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==================================================
// الانتقال بين الصفحات
// ==================================================

void openPage(BuildContext context, Widget page) {
  Navigator.push(context, MaterialPageRoute(builder: (_) => page));
}

// ==================================================
// أزرار الصفحة الرئيسية
// ==================================================

class HomeButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const HomeButton({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),

      child: SizedBox(
        width: double.infinity,
        height: 65,

        child: ElevatedButton(
          onPressed: onTap,

          style: ElevatedButton.styleFrom(
            backgroundColor: purple,
            foregroundColor: Colors.white,
            shape: const StadiumBorder(),
          ),

          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: fs(17), fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}

// ==================================================
// صفحة فيديو يوتيوب
// ==================================================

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
      // ==========================================
      // لتغيير الفيديو مستقبلاً
      // ضعي معرف فيديو يوتيوب الجديد هنا فقط
      // ==========================================

      videoId: 'EtZciH32x2s',

      autoPlay: false,

      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
      ),

      onLoadError: (error) {
        debugPrint('YouTube Error: $error');
      },
    );
  }

  @override
  void dispose() {
    controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: tr('فيديو السياحة في الأردن', 'Jordan Tourism Video'),

      child: Column(
        children: [
          const SizedBox(height: 20),

          Text(
            tr(
              'شاهدي الفيديو التعريفي عن الأردن',
              'Watch the Jordan tourism video',
            ),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: fs(23), fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          // مشغل فيديو يوتيوب
          ClipRRect(
            borderRadius: BorderRadius.circular(18),

            child: YoutubePlayer(
              controller: controller,
              aspectRatio: 16 / 9,
              autoPlayWhenVisible: false,
            ),
          ),

          const SizedBox(height: 25),

          // ==================================
          // زر الإيقاف الأحمر
          // ==================================
          SizedBox(
            width: double.infinity,
            height: 60,

            child: ElevatedButton.icon(
              onPressed: () {
                controller.pauseVideo();
              },

              icon: const Icon(Icons.pause_circle_filled, size: 28),

              label: Text(
                tr('إيقاف الفيديو', 'STOP VIDEO'),
                style: TextStyle(fontSize: fs(19), fontWeight: FontWeight.bold),
              ),

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          // ==================================
          // زر الاستمرار الأخضر
          // ==================================
          SizedBox(
            width: double.infinity,
            height: 60,

            child: ElevatedButton.icon(
              onPressed: () {
                controller.playVideo();
              },

              icon: const Icon(Icons.play_circle_fill, size: 28),

              label: Text(
                tr('استمرار الفيديو', 'CONTINUE VIDEO'),
                style: TextStyle(fontSize: fs(19), fontWeight: FontWeight.bold),
              ),

              style: ElevatedButton.styleFrom(
                backgroundColor: green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),

          const SizedBox(height: 25),

          Text(
            tr(
              'استمتعي بمشاهدة أجمل الأماكن السياحية في الأردن',
              'Enjoy discovering the beautiful tourist places in Jordan',
            ),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: fs(17), height: 1.7),
          ),
        ],
      ),
    );
  }
}

// ==================================================
// بيانات المعالم السياحية
// ==================================================

class TouristPlace {
  final String arName;
  final String enName;
  final String image;
  final String arInfo;
  final String enInfo;

  const TouristPlace({
    required this.arName,
    required this.enName,
    required this.image,
    required this.arInfo,
    required this.enInfo,
  });

  String get name => tr(arName, enName);
  String get info => tr(arInfo, enInfo);
}

// ==================================================
// المعالم الأربعة
// ==================================================

const places = [
  TouristPlace(
    arName: 'البتراء',
    enName: 'Petra',

    // تغيير صورة البتراء من هذا المسار
    image: 'assets/images/a1.jpg',

    arInfo: '''
الموقع الجغرافي

تقع البتراء في محافظة معان جنوب الأردن، وتبعد حوالي 240 كيلومتراً عن العاصمة عمان.

التاريخ

تُعد البتراء عاصمة مملكة الأنباط القديمة، وقد ازدهرت بسبب موقعها على طرق التجارة القديمة.

اشتهر الأنباط بقدرتهم على نحت المباني داخل الصخور الوردية وبأنظمة جمع المياه وتخزينها.

أهم المعالم

الخزنة
أشهر واجهة أثرية في مدينة البتراء.

السيق
ممر صخري ضيق يؤدي إلى الخزنة.

الدير
بناء ضخم منحوت في الجبال.

المدرج النبطي
مسرح أثري قديم كان يستخدم للعروض والتجمعات.

المقابر الملكية
مجموعة من الواجهات الصخرية المميزة.

الأنشطة السياحية

المشي واستكشاف السيق
زيارة الخزنة والدير
التصوير الفوتوغرافي
التعرف على الحضارة النبطية
استكشاف الآثار القديمة

نصائح للزوار

ارتداء أحذية مريحة
إحضار الماء
استخدام واقي الشمس
المحافظة على الآثار

أفضل وقت للزيارة

فصلا الربيع والخريف بسبب اعتدال درجات الحرارة.
''',

    enInfo: '''
LOCATION

Petra is located in Ma'an Governorate in southern Jordan, approximately 240 kilometres from Amman.

HISTORY

Petra was the capital of the ancient Nabataean Kingdom. It flourished because of its location on important trade routes.

The Nabataeans were famous for carving buildings into rose-coloured rocks and developing advanced water systems.

MAIN LANDMARKS

The Treasury
Petra's most famous monument.

The Siq
A narrow passage leading to the Treasury.

The Monastery
A huge rock-carved building.

The Nabataean Theatre
An ancient theatre.

Royal Tombs
Impressive rock facades.

ACTIVITIES

Exploring the Siq
Visiting the Treasury and Monastery
Photography
Learning about Nabataean history

VISITOR TIPS

Wear comfortable shoes
Bring water
Use sunscreen
Protect archaeological monuments

BEST TIME

Spring and autumn.
''',
  ),

  TouristPlace(
    arName: 'العقبة',
    enName: 'Aqaba',

    // تغيير صورة العقبة من هذا المسار
    image: 'assets/images/a2.jpg',

    arInfo: '''
الموقع الجغرافي

تقع العقبة في جنوب الأردن على ساحل البحر الأحمر، وهي المنفذ البحري الوحيد للأردن.

التاريخ

تمتلك العقبة تاريخاً تجارياً وبحرياً مهماً، فقد كانت محطة للقوافل التجارية والطرق البحرية.

وتطورت لتصبح مركزاً سياحياً واقتصادياً مهماً.

أهم المعالم

قلعة العقبة
متحف العقبة
شاطئ الغندور
ساحة الثورة العربية الكبرى
الشعاب المرجانية

الأنشطة السياحية

السباحة
الغوص
ركوب القوارب الزجاجية
الرياضات المائية
زيارة المنتجعات
تناول المأكولات البحرية

الشعاب المرجانية

تتميز مياه العقبة بوجود الشعاب المرجانية والكائنات البحرية المتنوعة، مما يجعلها مكاناً مناسباً لمحبي الغوص.

نصائح للزوار

استخدام واقي الشمس
المحافظة على الشعاب المرجانية
اتباع تعليمات السلامة
اختيار الشواطئ المناسبة

أفضل وقت للزيارة

الربيع والخريف من الفترات المناسبة للأنشطة البحرية.
''',

    enInfo: '''
LOCATION

Aqaba is located in southern Jordan on the Red Sea coast. It is Jordan's only seaport.

HISTORY

Aqaba has a long maritime and commercial history. It was an important station for trade routes and is now a major tourism and economic centre.

MAIN LANDMARKS

Aqaba Castle
Aqaba Museum
Al-Ghandour Beach
Great Arab Revolt Plaza
Coral reefs

ACTIVITIES

Swimming
Diving
Glass-bottom boat trips
Water sports
Visiting resorts
Seafood restaurants

CORAL REEFS

Aqaba is famous for its marine life and coral reefs, making it a popular destination for diving.

VISITOR TIPS

Use sunscreen
Protect coral reefs
Follow safety instructions
Choose suitable beaches

BEST TIME

Spring and autumn.
''',
  ),

  TouristPlace(
    arName: 'جرش',
    enName: 'Jerash',

    // تغيير صورة جرش من هذا المسار
    image: 'assets/images/a3.jpg',

    arInfo: '''
الموقع الجغرافي

تقع جرش في شمال الأردن، وتبعد حوالي 50 كيلومتراً عن العاصمة عمان.

التاريخ

تُعد جرش واحدة من أفضل المدن الرومانية المحفوظة في الشرق الأوسط.

ازدهرت خلال العصر الروماني وكانت جزءاً من اتحاد المدن العشر المعروف باسم الديكابولس.

أهم المعالم

قوس هادريان
الساحة البيضاوية
شارع الأعمدة
المسرح الجنوبي
معبد أرتميس
النافورة العامة

شارع الأعمدة

يُعد من أشهر الشوارع الأثرية في جرش، ويتميز بالأعمدة الحجرية التي تمتد على جانبيه.

الأنشطة السياحية

التجول بين الآثار
زيارة المسارح الرومانية
التصوير
التعرف على الحضارة الرومانية
حضور مهرجان جرش عند إقامته

نصائح للزوار

ارتداء أحذية مريحة
إحضار الماء
المحافظة على المواقع الأثرية
تخصيص وقت كافٍ للزيارة

أفضل وقت للزيارة

الربيع والخريف.
''',

    enInfo: '''
LOCATION

Jerash is located in northern Jordan, about 50 kilometres from Amman.

HISTORY

Jerash is one of the best-preserved Roman cities in the Middle East. It flourished during the Roman period and was part of the Decapolis league.

MAIN LANDMARKS

Hadrian's Arch
Oval Plaza
Colonnaded Street
South Theatre
Temple of Artemis
Nymphaeum

COLONNADED STREET

One of the most famous archaeological streets in Jerash, featuring stone columns on both sides.

ACTIVITIES

Exploring ancient ruins
Visiting Roman theatres
Photography
Learning about Roman civilisation
Attending the Jerash Festival

VISITOR TIPS

Wear comfortable shoes
Bring water
Protect archaeological sites
Allow enough visiting time

BEST TIME

Spring and autumn.
''',
  ),

  TouristPlace(
    arName: 'البحر الميت',
    enName: 'Dead Sea',

    // تغيير صورة البحر الميت من هذا المسار
    image: 'assets/images/a4.jpg',

    arInfo: '''
الموقع الجغرافي

يقع البحر الميت في غور الأردن، ويحده الأردن من الشرق وفلسطين من الغرب.

ويُعد أخفض منطقة مكشوفة على سطح اليابسة.

التاريخ والأهمية

عُرف البحر الميت منذ العصور القديمة بسبب ملوحة مياهه العالية وخصائصه الطبيعية.

وتحيط به مواقع تاريخية ودينية مهمة.

أهم المعالم

الشواطئ السياحية
المنتجعات والفنادق
جبل نيبو
المغطس
المحميات الطبيعية القريبة

الأنشطة السياحية

تجربة الطفو على سطح الماء
الاسترخاء على الشاطئ
زيارة المنتجعات
التصوير
زيارة المواقع التاريخية القريبة

خصائص البحر الميت

تتميز مياهه بارتفاع نسبة الأملاح، مما يساعد على الطفو فوق سطح الماء.

نصائح للزوار

تجنب دخول الماء إلى العينين
عدم شرب مياه البحر
عدم البقاء في الماء طويلاً
الاستحمام بالماء العذب بعد السباحة
اتباع تعليمات السلامة

أفضل وقت للزيارة

الربيع والخريف.
''',

    enInfo: '''
LOCATION

The Dead Sea is located in the Jordan Valley, between Jordan and Palestine. It is the lowest exposed land elevation on Earth.

HISTORY AND IMPORTANCE

The Dead Sea has been known since ancient times for its high salinity and natural characteristics.

MAIN LANDMARKS

Tourist beaches
Resorts and hotels
Mount Nebo
Bethany Beyond the Jordan
Nearby nature reserves

ACTIVITIES

Floating on the water
Relaxing on beaches
Visiting resorts
Photography
Exploring nearby historical sites

SPECIAL CHARACTERISTICS

The water has a very high salt concentration, allowing people to float easily.

VISITOR TIPS

Avoid water entering your eyes
Never drink the water
Avoid staying in the water too long
Rinse with fresh water
Follow safety instructions

BEST TIME

Spring and autumn.
''',
  ),
];

// ==================================================
// صفحة المعالم السياحية
// ==================================================

class PlacesPage extends StatelessWidget {
  const PlacesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: tr('المعالم السياحية', 'Tourist Attractions'),

      child: Column(
        children: [
          Text(
            tr(
              'اختاري المعلم السياحي الذي تريدين اكتشافه',
              'Choose a tourist attraction to explore',
            ),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: fs(22), fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          LayoutBuilder(
            builder: (context, constraints) {
              int columns = constraints.maxWidth > 600 ? 2 : 1;

              double width =
                  (constraints.maxWidth - (columns - 1) * 15) / columns;

              return Wrap(
                spacing: 15,
                runSpacing: 15,

                children: places.map((place) {
                  return SizedBox(
                    width: width,

                    child: Card(
                      clipBehavior: Clip.antiAlias,

                      child: InkWell(
                        onTap: () {
                          openPage(context, PlaceDetailsPage(place: place));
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
                                  color: purple.withOpacity(0.2),
                                  child: const Icon(Icons.landscape, size: 65),
                                );
                              },
                            ),

                            Padding(
                              padding: const EdgeInsets.all(16),

                              child: Text(
                                place.name,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: fs(22),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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

// ==================================================
// تفاصيل المعلم السياحي
// ==================================================

class PlaceDetailsPage extends StatelessWidget {
  final TouristPlace place;

  const PlaceDetailsPage({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: place.name,

      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),

            child: Image.asset(
              place.image,
              width: double.infinity,
              height: 260,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            place.name,
            style: TextStyle(
              fontSize: fs(29),
              fontWeight: FontWeight.w900,
              color: purple,
            ),
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(18),
            ),

            child: Text(
              place.info,
              style: TextStyle(fontSize: fs(17), height: 1.9),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================================================
// أسئلة الاختبار
// ==================================================

class Question {
  final String ar;
  final String en;
  final List<String> arOptions;
  final List<String> enOptions;
  final int answer;

  const Question({
    required this.ar,
    required this.en,
    required this.arOptions,
    required this.enOptions,
    required this.answer,
  });

  String get text => tr(ar, en);

  List<String> get options => settings.arabic ? arOptions : enOptions;
}

const questions = [
  Question(
    ar: 'ما اسم المدينة التي كانت عاصمة الأنباط؟',
    en: 'Which city was the capital of the Nabataeans?',
    arOptions: ['جرش', 'البتراء', 'العقبة', 'عمان'],
    enOptions: ['Jerash', 'Petra', 'Aqaba', 'Amman'],
    answer: 1,
  ),

  Question(
    ar: 'على أي بحر تطل مدينة العقبة؟',
    en: 'Which sea does Aqaba overlook?',
    arOptions: ['البحر المتوسط', 'البحر الأحمر', 'البحر الميت', 'بحر العرب'],
    enOptions: ['Mediterranean Sea', 'Red Sea', 'Dead Sea', 'Arabian Sea'],
    answer: 1,
  ),

  Question(
    ar: 'بماذا تشتهر جرش؟',
    en: 'What is Jerash famous for?',
    arOptions: ['الآثار الرومانية', 'الشعاب المرجانية', 'الشواطئ', 'الجبال'],
    enOptions: ['Roman ruins', 'Coral reefs', 'Beaches', 'Mountains'],
    answer: 0,
  ),

  Question(
    ar: 'ما الذي يميز مياه البحر الميت؟',
    en: 'What makes Dead Sea water special?',
    arOptions: ['المياه العذبة', 'الملوحة العالية', 'التجمد', 'قلة الأملاح'],
    enOptions: ['Fresh water', 'High salinity', 'Freezing', 'Low salt'],
    answer: 1,
  ),

  Question(
    ar: 'ما أشهر معلم في البتراء؟',
    en: 'What is Petra most famous for?',
    arOptions: ['قوس هادريان', 'الخزنة', 'قلعة العقبة', 'معبد أرتميس'],
    enOptions: [
      'Hadrian Arch',
      'The Treasury',
      'Aqaba Castle',
      'Temple of Artemis',
    ],
    answer: 1,
  ),
];

// ==================================================
// صفحة الاختبار
// ==================================================

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final AudioPlayer player = AudioPlayer();

  Timer? timer;

  int index = 0;
  int score = 0;
  int seconds = 20;

  int? selected;

  bool answered = false;
  bool finished = false;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  // العداد يبدأ من 20 ثانية لكل سؤال
  void startTimer() {
    timer?.cancel();

    seconds = 20;

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted || answered || finished) {
        t.cancel();
        return;
      }

      if (seconds <= 1) {
        t.cancel();

        setState(() {
          seconds = 0;
        });

        answer(null);
      } else {
        setState(() {
          seconds--;
        });
      }
    });
  }

  // ==========================================
  // أصوات الإجابات
  //
  // الإجابة الصحيحة: clap.wav
  // الإجابة الخاطئة: sad.wav
  //
  // مكان الملفات:
  // assets/sounds/
  // ==========================================

  Future<void> playSound(bool correct) async {
    try {
      await player.stop();

      if (correct) {
        await player.play(AssetSource('sounds/clap.mp3'));
      } else {
        await player.play(AssetSource('sounds/sad.wav'));
      }
    } catch (e) {
      debugPrint('Sound Error: $e');
    }
  }

  Future<void> answer(int? choice) async {
    if (answered || finished) return;

    timer?.cancel();

    bool correct = choice == questions[index].answer;

    setState(() {
      answered = true;
      selected = choice;

      if (correct) {
        score++;
      }
    });

    await playSound(correct);

    await Future.delayed(const Duration(milliseconds: 1400));

    if (!mounted) return;

    if (index == questions.length - 1) {
      setState(() {
        finished = true;
      });
    } else {
      setState(() {
        index++;
        selected = null;
        answered = false;
      });

      startTimer();
    }
  }

  void restart() {
    timer?.cancel();

    setState(() {
      index = 0;
      score = 0;
      seconds = 20;
      selected = null;
      answered = false;
      finished = false;
    });

    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: tr('اختبار المعلومات', 'Knowledge Quiz'),

      child: finished ? resultPage() : questionPage(),
    );
  }

  // ==========================================
  // عرض السؤال والخيارات والعداد
  // ==========================================

  Widget questionPage() {
    final q = questions[index];

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Text(
              tr('السؤال ${index + 1} من 5', 'Question ${index + 1} of 5'),
              style: TextStyle(fontSize: fs(17), fontWeight: FontWeight.bold),
            ),

            Container(
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: seconds <= 5 ? red : purple,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Text(
                '00:${seconds.toString().padLeft(2, '0')}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        LinearProgressIndicator(
          value: (index + 1) / 5,
          color: purple,
          minHeight: 9,
        ),

        const SizedBox(height: 30),

        Text(
          q.text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: fs(23),
            fontWeight: FontWeight.bold,
            height: 1.6,
          ),
        ),

        const SizedBox(height: 25),

        ...List.generate(4, (i) {
          Color color = Theme.of(context).colorScheme.surfaceContainerHighest;

          if (answered && i == q.answer) {
            color = green;
          } else if (answered && i == selected) {
            color = red;
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 13),

            child: SizedBox(
              width: double.infinity,
              height: 62,

              child: ElevatedButton(
                onPressed: answered ? null : () => answer(i),

                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  disabledBackgroundColor: color,
                  foregroundColor: answered ? Colors.white : null,
                  disabledForegroundColor: Colors.white,
                ),

                child: Text(
                  q.options[i],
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
          Text(
            selected == q.answer
                ? tr('إجابة صحيحة 🎉', 'Correct Answer 🎉')
                : tr('إجابة خاطئة', 'Wrong Answer'),

            style: TextStyle(
              color: selected == q.answer ? green : red,
              fontSize: fs(20),
              fontWeight: FontWeight.bold,
            ),
          ),
      ],
    );
  }

  // ==========================================
  // نتيجة الاختبار النهائية
  // ==========================================

  Widget resultPage() {
    double percentage = score / 5 * 100;

    return Column(
      children: [
        const Icon(Icons.emoji_events, color: Colors.amber, size: 110),

        const SizedBox(height: 20),

        Text(
          tr('انتهى الاختبار!', 'Quiz Completed!'),
          style: TextStyle(fontSize: fs(27), fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 25),

        Text(
          '$score / 5',
          style: TextStyle(
            fontSize: fs(45),
            fontWeight: FontWeight.w900,
            color: purple,
          ),
        ),

        Text(
          '${percentage.toStringAsFixed(0)}%',
          style: TextStyle(fontSize: fs(25), fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 20),

        Text(
          score == 5
              ? tr('ممتاز جداً 👏', 'Excellent 👏')
              : score >= 3
              ? tr('أحسنتِ', 'Well Done')
              : tr('حاولي مرة أخرى', 'Try Again'),

          style: TextStyle(fontSize: fs(23), fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 30),

        ElevatedButton.icon(
          onPressed: restart,
          icon: const Icon(Icons.refresh),
          label: Text(tr('إعادة الاختبار', 'Try Again')),

          style: ElevatedButton.styleFrom(
            backgroundColor: purple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(18),
          ),
        ),
      ],
    );
  }
}

// ==================================================
// صفحة التقييم
// ==================================================

class RatingPage extends StatefulWidget {
  const RatingPage({super.key});

  @override
  State<RatingPage> createState() => _RatingPageState();
}

class _RatingPageState extends State<RatingPage> {
  int rating = 0;
  bool submitted = false;

  final AudioPlayer player = AudioPlayer();

  Future<void> submit() async {
    if (rating == 0) return;

    setState(() {
      submitted = true;
    });

    try {
      // صوت التصفيق بعد إرسال التقييم
      // الملف: assets/sounds/applause.wav

      await player.play(AssetSource('sounds/applause.wav'));
    } catch (e) {
      debugPrint('Applause Error: $e');
    }
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: tr('تقييم التطبيق', 'Rate The App'),

      child: Column(
        children: [
          const Icon(Icons.star, color: Colors.amber, size: 100),

          const SizedBox(height: 20),

          Text(
            tr(
              'ما رأيك بتطبيق السياحة في الأردن؟',
              'What do you think about our app?',
            ),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: fs(23), fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 30),

          Wrap(
            alignment: WrapAlignment.center,

            children: List.generate(5, (i) {
              return IconButton(
                iconSize: 48,

                onPressed: submitted
                    ? null
                    : () {
                        setState(() {
                          rating = i + 1;
                        });
                      },

                icon: Icon(
                  i < rating ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                ),
              );
            }),
          ),

          const SizedBox(height: 30),

          if (!submitted)
            ElevatedButton(
              onPressed: submit,

              style: ElevatedButton.styleFrom(
                backgroundColor: purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(18),
              ),

              child: Text(tr('إرسال التقييم', 'Submit Rating')),
            )
          else
            Column(
              children: [
                const Icon(Icons.favorite, color: Colors.pink, size: 65),

                const SizedBox(height: 15),

                Text(
                  tr('شكراً لتقييمك ❤️', 'Thank you for your rating ❤️'),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: green,
                    fontSize: fs(23),
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                const Text('👏 👏 👏', style: TextStyle(fontSize: 45)),
              ],
            ),
        ],
      ),
    );
  }
}

// ==================================================
// صفحة إمكانية الوصول
// ==================================================

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: tr('إمكانية الوصول', 'Accessibility'),

      child: AnimatedBuilder(
        animation: settings,

        builder: (context, child) {
          return Column(
            children: [
              // الوضع الليلي والنهاري

              Card(
                child: SwitchListTile(
                  secondary: const Icon(Icons.dark_mode, color: purple),

                  title: Text(
                    tr('الوضع الليلي', 'Dark Mode'),
                    style: TextStyle(
                      fontSize: fs(19),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Text(
                    tr(
                      'تغيير مظهر التطبيق إلى الداكن',
                      'Change application appearance to dark',
                    ),
                  ),

                  value: settings.dark,

                  onChanged: (_) {
                    settings.changeTheme();
                  },
                ),
              ),

              const SizedBox(height: 15),

              // تغيير اللغة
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

                  subtitle: Text(settings.arabic ? 'العربية' : 'English'),

                  trailing: ElevatedButton(
                    onPressed: settings.changeLanguage,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: purple,
                      foregroundColor: Colors.white,
                    ),

                    child: Text(settings.arabic ? 'English' : 'العربية'),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // تكبير وتصغير الخط
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),

                  child: Column(
                    children: [
                      Text(
                        tr('حجم الخط', 'Font Size'),
                        style: TextStyle(
                          fontSize: fs(20),
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Slider(
                        value: settings.fontSize,
                        min: 0.8,
                        max: 1.5,
                        divisions: 7,
                        activeColor: purple,
                        onChanged: settings.changeFont,
                      ),

                      Text(
                        '${(settings.fontSize * 100).round()}%',
                        style: TextStyle(fontSize: fs(19)),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          IconButton(
                            onPressed: () {
                              settings.changeFont(
                                (settings.fontSize - 0.1)
                                    .clamp(0.8, 1.5)
                                    .toDouble(),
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
                              settings.changeFont(
                                (settings.fontSize + 0.1)
                                    .clamp(0.8, 1.5)
                                    .toDouble(),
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
                  settings.changeFont(1.0);
                },

                icon: const Icon(Icons.restart_alt),

                label: Text(tr('إعادة حجم الخط الافتراضي', 'Reset Font Size')),
              ),

              const SizedBox(height: 20),

              Text(
                tr(
                  'يهدف التطبيق إلى توفير تجربة استخدام سهلة ومريحة لجميع المستخدمين من خلال دعم اللغات والألوان وأحجام الخطوط المختلفة.',
                  'The application provides an accessible experience through language, theme and font size settings.',
                ),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: fs(16), height: 1.8),
              ),
            ],
          );
        },
      ),
    );
  }
}
