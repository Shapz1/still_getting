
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
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Container(
                height: 80,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [
                        Colors.green,
                        Colors.purple
                      ],
                  ),
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.black,
                      width: 5,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 20,
                      width: 30,
                    ),
                    Image.asset(
                      height: 70,
                        width: 70,
                        "assets/images/royal-lion-fitness-logo-latest-gym-branding-trends-vector.jpg"
                    ),
                    Container(
                      padding: EdgeInsets.all(8),
                      margin: EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 1,
                        )
                      ),
                      child: Icon(
                          Icons.mail,
                        size: 20,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 46,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [
                        Colors.green,
                        Colors.purple,
                      ],
                  ),
                ),
               child: TabBar(
                 dividerColor: Colors.black,
                   labelColor: Colors.white,
                 unselectedLabelColor: Colors.white70,
                 indicatorSize: TabBarIndicatorSize.tab,
                 indicator: UnderlineTabIndicator(
                   borderSide: BorderSide(
                     color: Colors.black,
                     width: 7,
                   ),
                 ),
                 tabs: [
                   Tab(text: "Feed"),
                   Tab(text: "Activity",)
                 ],
               ),
              ),
              Expanded(                      //Expanded
                child: TabBarView(
                  children: [SingleChildScrollView(
                    child: Column(
                      children: [
                        Image.asset(
                          height: 200,
                          width: double.infinity,
                          "assets/images/images.jpeg",
                          fit: BoxFit.fill,
                        ),
                        SizedBox(
                          height: 16,
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => AccessCodeScreen()),
                            );
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 16),
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "YOUR GYM ACCESS CODE",
                                      style: TextStyle(
                                        color: Colors.teal,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                    Text(
                                      "Tap to enlarge",
                                      style: TextStyle(
                                        color: Colors.teal,
                                        fontWeight: FontWeight.normal,
                                        fontStyle: FontStyle.normal,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                QrImageView(
                                  data: "SHAPZ-MEMBER-12345",
                                  size: 150,
                                ),
                                SizedBox(
                                  height: 16,
                                ),
                                GestureDetector(
                                  onTap: (){
                                    setState(() {
                                      isBright = !isBright;
                                    });
                                    if (isBright){
                                      ScreenBrightness.instance.setApplicationScreenBrightness(1.0);
                                    }
                                    else {
                                      ScreenBrightness.instance.resetApplicationScreenBrightness();
                                    }
                                  },
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        isBright ? Icons.dark_mode_outlined
                                            : Icons.light_mode_outlined,
                                      ),
                                      SizedBox(
                                        width: 6,
                                      ),
                                      Text(
                                        isBright ? "Tap to Darken" : "Tap to brighten for scanning",
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 16,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 5,
                                        ),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: Colors.teal.shade100,
                                          borderRadius: BorderRadius.circular(30),
                                        ),
                                        child: Text(
                                          showCode ? "34879265":"* * * * * * * * * * *",
                                          style: TextStyle(
                                              color: Colors.teal,
                                              fontSize: 20,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                        width: 4,
                                    ),
                                    IconButton(
                                        constraints: BoxConstraints(),
                                        onPressed: (){
                                          setState(() {
                                            showCode = !showCode;
                                          });
                                        },
                                      icon:
                                    Icon(
                                      showCode ?
                                      Icons.visibility_outlined:
                                          Icons.visibility_off_outlined,
                                      color: Colors.grey,
                                      size: 15,
                                    ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                    // ===== Tab 2: Activity =====
                    Center(
                      child: Text(
                        "Your activity will show here",
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
