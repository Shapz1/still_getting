import 'package:flutter/services.dart';
import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screen_brightness/screen_brightness.dart';
import 'package:still_getting/app_colors.dart';
import 'package:still_getting/how_to_use_screen.dart';

class AccessCodeScreen extends StatefulWidget {
  const AccessCodeScreen({super.key});

  @override
  State<AccessCodeScreen> createState() => _AccessCodeScreenState();
}

class _AccessCodeScreenState extends State<AccessCodeScreen> {
  bool showPin = false;
  String code = "SHAPZ-00000000";
  double progress = 0.0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    ScreenBrightness.instance.setApplicationScreenBrightness(1.0);
    makeNewCode();
    progress = (DateTime.now().second % 30) /30;

    timer = Timer.periodic(Duration(seconds: 1), (t) {
      int seconds = DateTime.now().second % 30;
      setState(() {
        progress = seconds / 30;
      });
      if (seconds == 0) {
        makeNewCode();
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    ScreenBrightness.instance.resetApplicationScreenBrightness();
    super.dispose();
  }

  void makeNewCode() {
    final random = Random();
    code = "SHAPZ-${10000000 + random.nextInt(90000000)}";
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: SafeArea(
          child: Column(
            children: [
              // Close (X) button
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              SizedBox(height: 20),

              // QR code
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: QrImageView(data: code, size: 220),
              ),
              SizedBox(height: 24),

              // Loading bar
              SizedBox(
                width: 290,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    color: AppColors.accent,
                    backgroundColor: AppColors.pillLight,
                  ),
                ),
              ),
              SizedBox(height: 24),

              // Title and subtitle
              Text(
                "Your Gym Access Code!",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                "Use the above code to enter the gym",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),

              // How to use button
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: AppColors.accent
                  ),
                ),
                onPressed: () {
                  setState(() {
                    showPin = false;
                  });
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HowToUseScreen()),
                  );
                },
                child: Text(
                  "How to use",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Spacer(),

              // PIN reminder
              Text("Pin Reminder", style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            showPin = !showPin;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColors.pillLight,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            showPin ? "34879265" : "* * * * * * * *",
                            style: TextStyle(color: AppColors.barSoft, fontSize: 20),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 4),
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: BoxConstraints(),
                      onPressed: () {
                        setState(() {
                          showPin = !showPin;
                        });
                      },
                      icon: Icon(
                        showPin
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: Colors.grey,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),

              // Close Gym Access button
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: 64,
                    width: double.infinity,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(32),
                      gradient: LinearGradient(
                        colors: [AppColors.accent, AppColors.bgBottom],
                      ),
                    ),
                    child: Text(
                      "Close Gym Access",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
