import 'package:still_getting/app_colors.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

class HowToUseScreen extends StatelessWidget {
  const HowToUseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.bgTop,
        body: Column(
          children: [
              //==== Dark header ===
            Container(
              width: double.infinity,
              color: AppColors.bgTop,
              child: SafeArea(
                  child: Padding(
                      padding: EdgeInsets.fromLTRB(16, 12, 12, 50),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: Icon(Icons.arrow_back_ios_new,
                            color: Colors.white),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                        //Title
                        Expanded(
                            child: Text(
                              "How to use",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                        ),
                        //Balance the back button
                        SizedBox(
                          width: 48,
                        ),
                      ],
                    ),
                  ),
              ),
            ),
          Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Gym Access Instructions",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(
                      height: 14
                    ),
                    Text(
                      "1. Open your Gym Access QR code. Launch your Gym Access QR code on your phone. If the code fails to load, enter your PIN on the keypad at the scanner and press OK!",
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: Colors.white70,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "2. Position Your Phone. Hold your phone approximately 6 inches!",
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: Colors.white70,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "3. The Scanner. Ensure your screen is facing the scanner and your phone remains flat and steady!",
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: Colors.white70,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "4. Scan and Enter. Wait for the confirmation beep. Once accepted, the access system will unlock, and you're ready to go. STAY JACKED 💪",
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: Colors.white70,
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        "assets/images/scanner_photo.jpeg",
                        height: 240,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Text(
                      "Having trouble? Make sure your phone is connected to the internet",
                      style: TextStyle(
                        fontSize: 18,
                        color: AppColors.textSoft,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      height: 64,
                      width: double.infinity,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(32),
                        gradient: LinearGradient(
                            colors: [AppColors.accent,
                              AppColors.bgBottom,
                            ],
                        ),
                      ),
                      child: Text(
                          "Still stuck?",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                  ],
                ),
              ),
          ),
          ],
        ),
      ),
    );
  }
}
