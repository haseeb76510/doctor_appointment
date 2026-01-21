import 'package:doc_bookr/screen/AppTheme/AppTheme.dart';
import 'package:doc_bookr/screen/patient/home/add_report_screen.dart';
import 'package:doc_bookr/screen/patient/home/home_screen.dart';
import 'package:doc_bookr/screen/patient/home/message_screen.dart';
import 'package:doc_bookr/screen/patient/home/schedule_screen.dart';
import 'package:doc_bookr/screen/patient/home/profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HomeNavbarScreen extends StatefulWidget {
  const HomeNavbarScreen({super.key});

  @override
  State<HomeNavbarScreen> createState() => _HomeNavbarScreenState();
}

class _HomeNavbarScreenState extends State<HomeNavbarScreen> {
  int _selectedIndex = 0;
  final _screen = [
    const HomeScreen(),
    const MessagesScreen(),
    const ScheduleScreen(),
    const Addreport(),
    const Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // Important for floating effect
      body: _screen[_selectedIndex],
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(20),
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(35),
          boxShadow: [
            BoxShadow(
              color: Apptheme.primary.withOpacity(0.2),
              blurRadius: 25,
              offset: const Offset(0, 10),
              spreadRadius: 2,
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(0, Icons.home_rounded, "Home"),
            _buildNavItem(1, CupertinoIcons.chat_bubble_text_fill, "Chat"),
            _buildNavItem(2, Icons.calendar_month_rounded, "Plan"),
            _buildNavItem(3, Icons.insert_drive_file_rounded, "Docs"),
            _buildNavItem(4, Icons.person_rounded, "Profile"),
          ],
        ),
      ).animate().slideY(
          begin: 1, end: 0, duration: 600.ms, curve: Curves.easeOutBack),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(30),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(
            horizontal: isSelected ? 16 : 10, vertical: 10),
        decoration: isSelected
            ? BoxDecoration(
                gradient: Apptheme.mainGradient,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                    BoxShadow(
                      color: Apptheme.primary.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ])
            : const BoxDecoration(color: Colors.transparent),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.grey.shade400,
              size: 26,
            ).animate(target: isSelected ? 1 : 0).scale(
                begin: const Offset(0.8, 0.8),
                end: const Offset(1.1, 1.1),
                duration: 200.ms),
            if (isSelected)
              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                )
                    .animate()
                    .fadeIn(duration: 200.ms)
                    .slideX(begin: -0.2, end: 0),
              ),
          ],
        ),
      ),
    );
  }
}
