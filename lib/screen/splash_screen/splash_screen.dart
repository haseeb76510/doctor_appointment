import 'dart:async';
import 'package:doc_bookr/model/Doctor/Doctor_Model.dart';
import 'package:doc_bookr/model/Patient/Patient_Model.dart';
import 'package:doc_bookr/screen/onborading_screen/onborading_screen1.dart';
import 'package:doc_bookr/screen/doctor/Doctor_Home/dcotor_home_navbar.dart';
import 'package:doc_bookr/screen/patient/home/home_navbar_screen.dart';
import 'package:doc_bookr/screen/static_data/staticdata.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_animate/flutter_animate.dart'; // Modern animations
import 'package:doc_bookr/screen/custom_widgets/animated_background.dart';

class MyCustomSplashScreen extends StatefulWidget {
  const MyCustomSplashScreen({super.key});

  @override
  _MyCustomSplashScreenState createState() => _MyCustomSplashScreenState();
}

class _MyCustomSplashScreenState extends State<MyCustomSplashScreen> {
  @override
  void initState() {
    super.initState();
    // Run data fetching concurrently with animation delay
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Ensure the splash is visible for at least 3 seconds for the animations to play fully
    final minDelay = Future.delayed(const Duration(seconds: 3));
    final dataFetch = getDataFromSF();

    await Future.wait([minDelay, dataFetch]);
  }

  Future<void> getDataFromSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? patientId = prefs.getString("patient");
    String? doctorId = prefs.getString("doctor");

    print("Checking Session - Patient: $patientId, Doctor: $doctorId");

    StaticData.patient = patientId ?? "";
    StaticData.doctor = doctorId ?? "";

    if (patientId != null && patientId.isNotEmpty) {
      await fetchpatientByUUID(patientId, context);
    } else if (doctorId != null && doctorId.isNotEmpty) {
      await fetchdoctorByUUID(doctorId, context);
    } else {
      _navigateTo(const IntroScreen());
    }
  }

  void _navigateTo(Widget page) {
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => page),
      (route) => false,
    );
  }

  Future<void> fetchdoctorByUUID(String uuid, BuildContext context) async {
    try {
      var snapshot =
          await StaticData.firebase.collection("doctor").doc(uuid).get();
      if (snapshot.exists) {
        var user = DoctorModel.fromMap(snapshot.data()!);
        StaticData.doctor = user.id;
        StaticData.doctorModel = user;
        StaticData.updatetokken(StaticData.token, user.id.toString(), "doctor");
        _navigateTo(const DoctorHomeNavbar());
      } else {
        _navigateTo(const IntroScreen());
      }
    } catch (e) {
      print('Error fetching doctor: $e');
      _navigateTo(const IntroScreen());
    }
  }

  Future<void> fetchpatientByUUID(String uuid, BuildContext context) async {
    try {
      var snapshot =
          await StaticData.firebase.collection("patient").doc(uuid).get();
      if (snapshot.exists) {
        var user = PatientModel.fromMap(snapshot.data()!);
        StaticData.patient = user.id;
        StaticData.patientmodel = user;
        StaticData.updatetokken(
            StaticData.token, user.id.toString(), "patient");
        _navigateTo(const HomeNavbarScreen());
      } else {
        _navigateTo(const IntroScreen());
      }
    } catch (e) {
      print('Error fetching patient: $e');
      _navigateTo(const IntroScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    // Beautiful animated gradient background
    return Scaffold(
      body: AnimatedGradientBackground(
        child: SizedBox(
          // Changed to SizedBox/Container to fill space
          width: double.infinity,
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo Container
              Container(
                height: 120,
                width: 120,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      spreadRadius: 5,
                    )
                  ],
                ),
                child: const Icon(
                  Icons
                      .medical_services_rounded, // Placeholder icon or use text logic
                  size: 60,
                  color: Colors.white,
                ),
              )
                  .animate()
                  .scale(duration: 800.ms, curve: Curves.easeOutBack)
                  .fadeIn(duration: 600.ms)
                  .shimmer(
                      delay: 1000.ms, duration: 1500.ms, color: Colors.white54),

              const SizedBox(height: 40),

              // Text Title
              const Text(
                "Time To Thrive",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                  fontFamily: 'Roboto', // Or system default
                  shadows: [
                    Shadow(
                      color: Colors.black26,
                      offset: Offset(0, 4),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 500.ms, duration: 800.ms).moveY(
                  begin: 20, end: 0, delay: 500.ms, curve: Curves.easeOut),

              const SizedBox(height: 16),

              // Subtitle or Tagline (Optional)
              Text(
                "Your Health, Our Priority",
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ).animate().fadeIn(delay: 1000.ms, duration: 800.ms),

              const SizedBox(height: 60),

              // Loading Indicator
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                strokeWidth: 2,
              ).animate().fadeIn(delay: 1500.ms),
            ],
          ),
        ),
      ),
    );
  }
}
