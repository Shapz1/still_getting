import 'package:still_getting/app_colors.dart';
import 'package:flutter/services.dart';
import 'package:still_getting/inbox_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:still_getting/seletct_gym_screen.dart';
import 'package:still_getting/access_code_screen.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screen_brightness/screen_brightness.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isBright = false;
  bool showCode = false;
  String homeGym = "Shapz Fitness Arena Eket";
  String myGym = "Shapz Fitness Arena Eket";

  // ===== YOUR PLAN VISIT DATA ====
  List<String> days = [
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
    "Sunday",
  ];

  // TODAY'S DAY NAME, WORKED OUT FROM THE PHONE'S DATA
  String today = [
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
    "Sunday",
  ][DateTime.now().weekday - 1];

  // THE DAY CHART IS SHOWING
  late String selectedDay = today;

  // HOW MANY PEOPLE ARE IN THE GYM RIGHT NOW
  int liveCount = 10;

  // THE MEMBER'S NAME
  String userName = "Shedrach";

  // TODO: GET REAL NAME FROM MEMBER'S ACCOUNT

  // GOOD MORNING / AFTERNOON / EVENING
  String greeting() {
    int hour = DateTime.now().hour;
    if (hour < 12) return "Good morning";
    if (hour < 17) return "Good afternoon";
    return "Good evening";
  }

  // TO DO: GET THE REAL LIVE COUNT FROM THE SERVER (DOOR SCANNER CHECK-INS)

  // 16 NUMBERS PER DAY: ONE FOR EACH HOUR FROM 6AM TO 9PM (BIGGER = BUSIER)
  Map<String, Map<String, List<int>>> gymBusyTimes = {
    "Shapz Fitness Arena Eket": {
      "Monday": [
        30,
        35,
        38,
        45,
        48,
        50,
        52,
        54,
        50,
        52,
        65,
        85,
        95,
        65,
        62,
        55,
      ],
      "Tuesday": [
        28,
        33,
        40,
        44,
        46,
        50,
        55,
        52,
        50,
        55,
        68,
        88,
        90,
        70,
        60,
        50,
      ],
      "Wednesday": [
        30,
        34,
        39,
        45,
        47,
        49,
        53,
        55,
        52,
        54,
        66,
        84,
        92,
        68,
        61,
        52,
      ],
      "Thursday": [
        27,
        32,
        37,
        43,
        46,
        48,
        50,
        52,
        50,
        53,
        64,
        80,
        88,
        66,
        58,
        50,
      ],
      "Friday": [
        25,
        30,
        35,
        40,
        45,
        50,
        55,
        58,
        55,
        52,
        60,
        70,
        72,
        55,
        45,
        35,
      ],
      "Saturday": [
        15,
        25,
        45,
        65,
        80,
        85,
        82,
        75,
        65,
        55,
        50,
        45,
        40,
        35,
        30,
        25,
      ],
      "Sunday": [
        10,
        20,
        40,
        55,
        70,
        75,
        72,
        65,
        60,
        55,
        50,
        45,
        40,
        35,
        30,
        20,
      ],
    },
    "Shapz Fitness Arena Ghana": {
      "Monday": [
        20,
        25,
        30,
        35,
        40,
        45,
        50,
        60,
        70,
        75,
        80,
        90,
        85,
        60,
        40,
        30,
      ],
      "Tuesday": [
        22,
        28,
        32,
        36,
        42,
        46,
        52,
        58,
        68,
        72,
        82,
        88,
        80,
        58,
        42,
        28,
      ],
      "Wednesday": [
        18,
        24,
        30,
        34,
        40,
        44,
        50,
        56,
        66,
        70,
        78,
        86,
        82,
        55,
        38,
        26,
      ],
      "Thursday": [
        20,
        26,
        31,
        35,
        41,
        45,
        51,
        57,
        67,
        71,
        79,
        87,
        83,
        57,
        39,
        27,
      ],
      "Friday": [
        15,
        20,
        25,
        30,
        35,
        40,
        45,
        50,
        55,
        60,
        65,
        70,
        60,
        45,
        30,
        20,
      ],
      "Saturday": [
        30,
        50,
        70,
        90,
        95,
        90,
        80,
        70,
        60,
        50,
        40,
        35,
        30,
        25,
        20,
        15,
      ],
      "Sunday": [
        10,
        15,
        25,
        35,
        45,
        55,
        60,
        55,
        50,
        45,
        40,
        35,
        30,
        25,
        20,
        10,
      ],
    },
    "Shapz Fitness Arena Abuja": {
      "Monday": [
        40,
        45,
        50,
        55,
        60,
        50,
        45,
        40,
        45,
        55,
        70,
        80,
        75,
        60,
        45,
        35,
      ],
      "Tuesday": [
        38,
        42,
        48,
        52,
        58,
        52,
        46,
        42,
        48,
        58,
        72,
        82,
        78,
        62,
        46,
        34,
      ],
      "Wednesday": [
        40,
        44,
        50,
        54,
        60,
        50,
        44,
        40,
        46,
        56,
        70,
        80,
        76,
        60,
        44,
        32,
      ],
      "Thursday": [
        36,
        40,
        46,
        50,
        56,
        48,
        42,
        38,
        44,
        54,
        68,
        78,
        74,
        58,
        42,
        30,
      ],
      "Friday": [
        30,
        35,
        40,
        45,
        50,
        45,
        40,
        35,
        40,
        45,
        55,
        60,
        55,
        45,
        35,
        25,
      ],
      "Saturday": [
        20,
        40,
        60,
        75,
        90,
        95,
        85,
        70,
        60,
        50,
        45,
        40,
        35,
        30,
        25,
        20,
      ],
      "Sunday": [
        10,
        20,
        30,
        45,
        60,
        65,
        60,
        55,
        50,
        45,
        40,
        35,
        30,
        25,
        20,
        10,
      ],
    },
  };

  // TODO: REPLACE WITH REAL BUSY-TIME DATA FOR EACH GYM BRANCH FROM THE SERVER
  // GYM INFORMATION FOR EACH BRANCH
  Map<String, Map<String, String>> gymInfo = {
    "Shapz Fitness Arena Eket": {
      "hours": "24 hours/day, 7 days a week",
      "address": "Coming soon",
      "phone": "Coming soon",
    },
    "Shapz Fitness Arena Ghana": {
      "hours": "24 hours/day, 7 days a week",
      "address": "Coming soon",
      "phone": "Coming soon",
    },
    "Shapz Fitness Arena Abuja": {
      "hours": "24 hours/day, 7 days a week",
      "address": "Coming soon",
      "phone": "Coming soon",
    },
  };

  // TODO: PUT THE REAL ADDRESS AND PHONE FOR EACH BRANCH WHEN READY

  @override
  void initState() {
    super.initState();
    loadGym();
  }

  Future<void> loadGym() async {
    final prefs = await SharedPreferences.getInstance();
    String? savedGym = prefs.getString("myGym");
    if (savedGym != null) {
      setState(() {
        myGym = savedGym;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    List<int> bars = gymBusyTimes[myGym]?[selectedDay] ?? [];
    int nowSlot = DateTime.now().hour - 6;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.bgTop, AppColors.bgBottom],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(20, 12, 12, 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                greeting(),
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textSoft,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                userName,
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                "Welcome to Shapz Fitness Arena.",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.white70,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                " Stay jacked 💪",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColors.accent,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => InboxScreen(),
                              ),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.all(8),
                            margin: EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 1),
                            ),
                            child: Icon(
                              Icons.mail,
                              size: 20,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 48,
                    width: double.infinity,
                    child: TabBar(
                      dividerColor: AppColors.cardBorder,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.white70,
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicator: UnderlineTabIndicator(
                        borderSide: BorderSide(
                          color: AppColors.accent,
                          width: 3,
                        ),
                      ),
                      tabs: [
                        Tab(text: "Feed"),
                        Tab(text: "Activity"),
                      ],
                    ),
                  ),
                  Expanded(
                    //Expanded
                    child: TabBarView(
                      physics: NeverScrollableScrollPhysics(),
                      children: [
                        SingleChildScrollView(
                          child: Column(
                            children: [
                              Image.asset(
                                height: 200,
                                width: double.infinity,
                                "assets/images/images.jpeg",
                                fit: BoxFit.cover,
                              ),
                              SizedBox(height: 16),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    showCode = false;
                                  });
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => AccessCodeScreen(),
                                    ),
                                  );
                                },
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 16),
                                  padding: EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: AppColors.card,
                                    border: Border.all(
                                      color: AppColors.cardBorder,
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "YOUR GYM ACCESS CODE",
                                            style: TextStyle(
                                              color: AppColors.accent,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),
                                          Text(
                                            "Tap to enlarge",
                                            style: TextStyle(
                                              color: AppColors.accent,
                                              fontWeight: FontWeight.normal,
                                              fontStyle: FontStyle.normal,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 20),
                                      // QR CODE SECTION=====
                                      QrImageView(
                                        data: "SHAPZ-MEMBER-12345",
                                        size: 150,
                                        backgroundColor: Colors.white,
                                      ),
                                      SizedBox(height: 16),
                                      GestureDetector(
                                        behavior: HitTestBehavior.opaque,
                                        onTap: () {
                                          setState(() {
                                            isBright = !isBright;
                                          });
                                          if (isBright) {
                                            ScreenBrightness.instance
                                                .setApplicationScreenBrightness(
                                                  1.0,
                                                );
                                          } else {
                                            ScreenBrightness.instance
                                                .resetApplicationScreenBrightness();
                                          }
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              isBright
                                                  ? Icons.dark_mode_outlined
                                                  : Icons.light_mode_outlined,
                                              color: Colors.white70,
                                            ),
                                            SizedBox(width: 6),
                                            Text(
                                              isBright ? "Tap to Darken" : "Tap to brighten for scanning",
                                              style: TextStyle(
                                                color: Colors.white70,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 16),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  showCode = !showCode;
                                                });
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 5,
                                                ),
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: AppColors.cardBorder,
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                ),
                                                child: Text(
                                                  showCode
                                                      ? "34879265"
                                                      : "* * * * * * * * * * *",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 20,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 4),
                                          IconButton(
                                            constraints: BoxConstraints(),
                                            onPressed: () {
                                              setState(() {
                                                showCode = !showCode;
                                              });
                                            },
                                            icon: Icon(
                                              showCode
                                                  ? Icons
                                                        .visibility_off_outlined
                                                  : Icons.visibility_outlined,
                                              color: Colors.white70,
                                              size: 15,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              // ===== THE GYM CARD =====
                              SizedBox(height: 16),
                              GestureDetector(
                                onTap: () async {
                                  final result = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SelectGymScreen(
                                        homeGym: homeGym,
                                        currentGym: myGym,
                                      ),
                                    ),
                                  );
                                  if (result != null) {
                                    setState(() {
                                      myGym = result;
                                    });
                                    final prefs =
                                        await SharedPreferences.getInstance();
                                    await prefs.setString("myGym", myGym);
                                  }
                                },
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 16),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 24,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.card,
                                    border: Border.all(
                                      color: AppColors.cardBorder,
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        myGym,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      Icon(
                                        Icons.fitness_center,
                                        color: AppColors.accent,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: 16),
                              // ===== PLAN YOUR GYM VISIT HERE =====
                              Container(
                                margin: EdgeInsets.symmetric(horizontal: 16),
                                padding: EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: AppColors.card,
                                  border: Border.all(
                                    color: AppColors.cardBorder,
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Plan your visit",
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(height: 12),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          selectedDay == today
                                              ? "Today"
                                              : selectedDay,
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: AppColors.textSoft,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        if (selectedDay == today)
                                          Text(
                                            liveCount <= 10
                                                ? "Live: 10 or fewer"
                                                : "Live: $liveCount",
                                            style: TextStyle(
                                              fontSize: 18,
                                              color: AppColors.accent,
                                            ),
                                          ),
                                      ],
                                    ),
                                    SizedBox(height: 12),
                                    Divider(
                                      height: 1,
                                      color: AppColors.cardBorder,
                                    ),
                                    SizedBox(height: 30),
                                    // THE BAR
                                    SizedBox(
                                      height: 120,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          for (int i = 0; i < bars.length; i++)
                                            Expanded(
                                              child: Container(
                                                height: bars[i].toDouble(),
                                                margin: EdgeInsets.symmetric(
                                                  horizontal: 2,
                                                ),
                                                color:
                                                    selectedDay == today &&
                                                        i == nowSlot
                                                    ? Colors.white
                                                    : AppColors.barSoft,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Row(
                                      children: [
                                        for (int i = 0; i < 16; i++)
                                          Expanded(
                                            child: i % 3 == 0
                                                ? RotatedBox(
                                                    quarterTurns: 1,
                                                    child: Text(
                                                      [
                                                        "6am",
                                                        "9am",
                                                        "12pm",
                                                        "3pm",
                                                        "6pm",
                                                        "9pm",
                                                      ][i ~/ 3],
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        color:
                                                            AppColors.textSoft,
                                                      ),
                                                    ),
                                                  )
                                                : SizedBox(),
                                          ),
                                      ],
                                    ),
                                    SizedBox(height: 20),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: [
                                          for (String day in days)
                                            GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  selectedDay = day;
                                                });
                                              },
                                              child: Container(
                                                margin: EdgeInsets.only(
                                                  right: 9,
                                                ),
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                  vertical: 12,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: selectedDay == day
                                                      ? AppColors.accent
                                                      : Colors.transparent,
                                                  border: Border.all(
                                                    color: AppColors.cardBorder,
                                                    width: 1.5,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                ),
                                                child: Text(
                                                  day,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 16),
                              //===== GYM INFORMATION =====
                              Container(
                                width: double.infinity,
                                margin: EdgeInsets.symmetric(horizontal: 16),
                                padding: EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: AppColors.card,
                                  border: Border.all(
                                    color: AppColors.cardBorder,
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "Gym Information",
                                          style: TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                        Icon(
                                          Icons.info_outline,
                                          color: AppColors.accent,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 20),
                                    Text(
                                      "Opening Hours",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(height: 6),
                                    Text(
                                      gymInfo[myGym]?["hours"] ?? "",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: AppColors.textSoft,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 16),
                            ],
                          ),
                        ),
                        // ===== Tab 2: Activity =====
                        Center(
                          child: Text(
                            "Your activity will show here",
                            style: TextStyle(
                              fontSize: 18,
                              color: AppColors.textSoft,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
