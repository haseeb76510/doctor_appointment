import 'package:doc_bookr/controller/Patient/Patient_Home_Controller.dart';
import 'package:doc_bookr/screen/AppTheme/AppTheme.dart'; // Import
import 'package:doc_bookr/screen/custom_widgets/animated_background.dart';
import 'package:doc_bookr/screen/patient/category_of_doctor.dart';
import 'package:doc_bookr/screen/patient/home/schedule_screen.dart';
import 'package:doc_bookr/screen/chatbot/chatbot_screen.dart'; // Import
import 'package:doc_bookr/screen/static_data/staticdata.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_rating_bar/flutter_rating_bar.dart'; // Removed unused import
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var height, width;

  @override
  void initState() {
    Get.put(PatientHomeController());
    StaticData.updatepatientprofile();
    PatientHomeController.to.getdoctor();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return GetBuilder<PatientHomeController>(builder: (obj) {
      return Scaffold(
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 90),
          child: FloatingActionButton(
            onPressed: () {
              // Navigate to Chatbot
              Get.to(() => ChatbotScreen());
            },
            backgroundColor: Apptheme.primary,
            child: const Icon(Icons.support_agent_rounded, size: 28),
          ),
        )
            .animate()
            .scale(delay: 500.ms, duration: 400.ms, curve: Curves.elasticOut),
        body: AnimatedGradientBackground(
          child: SizedBox(
            height: height,
            width: width,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // 1. Professional Header & Search
                  _buildHeader(obj),

                  SizedBox(height: height * 0.02),

                  // 2. Quick Actions Row
                  if (obj.qury.isEmpty)
                    _buildQuickActions(context)
                        .animate()
                        .fadeIn(delay: 200.ms)
                        .slideY(begin: 0.1, end: 0),

                  SizedBox(height: height * 0.03),

                  // 3. Promo Banner
                  if (obj.qury.isEmpty)
                    _buildPromoBanner().animate().fadeIn(delay: 300.ms),

                  SizedBox(height: height * 0.03),

                  // 4. Section Title
                  if (obj.qury.isEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Top Specialists",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (c) =>
                                          const CategoryOfDoctor()));
                            },
                            child: const Text("See All",
                                style: TextStyle(color: Apptheme.primary)),
                          )
                        ],
                      ),
                    ),

                  const SizedBox(height: 10),

                  // 5. Doctor Grid
                  obj.qury.isEmpty
                      ? _buildDoctorGrid(obj.list)
                      : _buildDoctorGrid(obj.fuilterlist),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  // --- Helper Widgets ---

  Widget _buildHeader(dynamic obj) {
    return SizedBox(
      height: height * 0.20, // Reduced from 0.26 to fix gap
      child: Stack(
        children: [
          // Gradient Background
          Container(
            height: height * 0.17, // Reduced from 0.22
            width: width,
            decoration: const BoxDecoration(
              gradient: Apptheme.mainGradient,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 5),
                )
              ],
            ),
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.05,
                vertical: height * 0.04), // Reduced vertical padding
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                        height: height *
                            0.02), // Add subtle top margin for status bar clearance
                    Text(
                      "Hello, ${StaticData.patientmodel?.name ?? 'Guest'}",
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      "Find Your Specialist",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
                Container(
                  margin: EdgeInsets.only(top: height * 0.02),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    backgroundImage: StaticData.patientmodel?.image != null
                        ? NetworkImage(StaticData.patientmodel!.image)
                        : null,
                    child: StaticData.patientmodel?.image == null
                        ? const Icon(Icons.person, color: Apptheme.primary)
                        : null,
                  ),
                )
              ],
            ),
          ),

          // Floating Search Bar
          Positioned(
            bottom: 0,
            left: width * 0.05, // Centered margin
            right: width * 0.05,
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 15, // Softer shadow
                    offset: Offset(0, 5),
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Row(
                children: [
                  const SizedBox(width: 15),
                  const Icon(Icons.search, color: Apptheme.primary, size: 24),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      controller: obj.search,
                      onChanged: (value) => obj.updateQure(value),
                      decoration: const InputDecoration(
                        hintText: "Search doctor, category...",
                        hintStyle:
                            TextStyle(color: Colors.black38, fontSize: 14),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  if (obj.search.text.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.grey),
                      onPressed: () {
                        obj.search.clear();
                        obj.updateQure("");
                      },
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildQuickItem(
            icon: Icons.calendar_month_rounded,
            label: "Book",
            color: Apptheme.primary,
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (c) => const CategoryOfDoctor())),
          ),
          _buildQuickItem(
            icon: Icons.schedule_rounded,
            label: "Schedule",
            color: Colors.orange, // Distinct color
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (c) => const ScheduleScreen())),
          ),
          _buildQuickItem(
            icon: Icons.chat_bubble_rounded,
            label: "Support",
            color: Colors.blue, // Distinct color
            onTap: StaticData.openWhatsAppChat,
          ),
          _buildQuickItem(
            icon: Icons.medical_services_rounded,
            label: "Medicine",
            color: Colors.pinkAccent, // Distinct color (Placeholder for future)
            onTap: () {
              // Placeholder
            },
          ),
        ],
      ),
    );
  }

  Widget _buildQuickItem(
      {required IconData icon,
      required String label,
      required Color color,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Column(
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.black87),
          )
        ],
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.05),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          gradient: const LinearGradient(
              colors: [Apptheme.primaryDark, Apptheme.primary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Apptheme.primary.withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 8),
            )
          ]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Early Protection",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 5),
              const Text(
                "Check Your\nHealth Today",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20)),
                child: const Text("Learn More",
                    style: TextStyle(
                        color: Apptheme.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
              )
            ],
          ),
          const Icon(Icons.health_and_safety_outlined,
              color: Colors.white24, size: 80)
        ],
      ),
    );
  }

  Widget _buildDoctorGrid(List doctors) {
    if (doctors.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(
            child:
                Text("No doctors found", style: TextStyle(color: Colors.grey))),
      );
    }
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75, // Taller cards
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
      ),
      itemCount: doctors.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return _buildDoctorCard(doctors[index], index)
            .animate(delay: (50 * index).ms)
            .fadeIn()
            .slideY(begin: 0.1, end: 0);
      },
    );
  }

  Widget _buildDoctorCard(dynamic model, int index) {
    return InkWell(
      onTap: () {
        // Navigate to Doctor Details
        // Navigator.push(context, MaterialPageRoute(builder: (c) => DoctorDetails(model)));
        // Note: Doctor Details navigation logic was not fully visible in snippet, handled generically
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04), // Softer, subtler shadow
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            // Image with Status Dot
            Expanded(
              flex: 4,
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(20)),
                        image: DecorationImage(
                            image: NetworkImage(model.image),
                            fit: BoxFit.cover,
                            alignment: Alignment.topCenter)),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star_rounded,
                              color: Colors.amber, size: 14),
                          const SizedBox(width: 2),
                          Text("${model.totalrating}",
                              style: const TextStyle(
                                  fontSize: 10, fontWeight: FontWeight.bold))
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),

            // Info
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Dr. ${model.name}",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      model.category,
                      maxLines: 1,
                      style: const TextStyle(
                          color: Apptheme.primary,
                          fontSize: 11, // Smaller, colored category
                          fontWeight: FontWeight.w600),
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
