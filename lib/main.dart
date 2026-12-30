// TODO: LATER, CHNAGE THE APP COLORS TO A DARK NAVY / BLUE THEME, WITH ALL COLORS IN ONE APPColors FILE
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:still_getting/login_screen.dart';
import 'package:still_getting/main_screen.dart';
import 'package:still_getting/still_getting/home_screen.dart';

void main(){
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    ),
  );
}