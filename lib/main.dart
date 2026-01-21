import 'package:doc_bookr/screen/AppTheme/AppTheme.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:doc_bookr/screen/splash_screen/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Apptheme.primary, statusBarBrightness: Brightness.dark));
  // await tz.initializeTimeZone();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Doc Bookr',
      theme: Apptheme.lightTheme,
      home: const MyCustomSplashScreen(),
    );
  }
}
