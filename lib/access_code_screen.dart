import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screen_brightness/screen_brightness.dart';

class AccessCodeScreen extends StatefulWidget {
  const AccessCodeScreen({super.key});

  @override
  State<AccessCodeScreen> createState() => _AccessCodeScreenState();
}

class _AccessCodeScreenState extends State<AccessCodeScreen> {
  @override
  void initState(){
    super.initState();
    ScreenBrightness.instance.setApplicationScreenBrightness(1.0);
    checkBrightness();
  }
  @override
  void dispose (){
    ScreenBrightness.instance.resetApplicationScreenBrightness();
    super.dispose();
  }
  void checkBrightness()async{
    final level = await ScreenBrightness.instance.application;
    print("Brightness is now: $level");
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              QrImageView(
                  data: "SHAPZ-MEMBER-12345",
              size: 250,
              ),
              SizedBox(
                height: 24,
              ),
              Text(
                "Your Gym Access Code!",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 8,
              ),
              Text(
                "Use the above code to emter the gym"
              ),
            ],
          ),
      ),
    );
  }
}
