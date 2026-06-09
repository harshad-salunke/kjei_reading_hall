import 'dart:convert';

import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kjei_reading_hall/Models/UserModle.dart';
import 'package:kjei_reading_hall/global/AppColors.dart';
import 'package:kjei_reading_hall/pages/LoginPage/LoginPage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home.dart';
import 'package:flutter/services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); //important
  await Firebase.initializeApp();
  await FirebaseAppCheck.instance.activate(
    webRecaptchaSiteKey: 'recaptcha-v3-site-key',
  );
  SharedPreferences sharedPreferences=await SharedPreferences.getInstance();
  String jsonString = sharedPreferences.getString('user_data').toString();
  UserModel userModel=UserModel('phone_number', 'name', 'roll_no', 'uid', 'join_date', 'clg_name', 'clg_year', 'clg_branch', 'gender');
  if(jsonString=='null'){
    jsonString=json.encode(userModel.toJson());
  }
  Map<String, dynamic> map = json.decode(jsonString);
  print(map);
  userModel=UserModel.fromJson(map);
  runApp( MyApp(userModel));
}
class MyApp extends StatefulWidget {
  UserModel userModel;
  MyApp(this.userModel);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  User? user = FirebaseAuth.instance.currentUser;

  bool isUserSingin=false;
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: app_bar_color, // status bar color
    ));
    return MaterialApp(
      theme: ThemeData(
        primaryColor: app_bar_color.withOpacity(1), // set app bar color
        scaffoldBackgroundColor: app_bar_color.withOpacity(1),
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      debugShowCheckedModeBanner: false,
      home:isUserSingin?Home(widget.userModel):LoginPage(),
    );
  }

  @override
  void initState() {
    if (user == null) {
      isUserSingin=false;
    }else{
      isUserSingin=true;

    }
  }

}




