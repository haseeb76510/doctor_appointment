import 'package:doc_bookr/screen/AppTheme/AppTheme.dart';
import 'package:doc_bookr/screen/custom_widgets/animated_background.dart';
import 'package:doc_bookr/screen/signup_login/signin_screen.dart';
import 'package:doc_bookr/screen/signup_login/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart'; // Import flutter_animate

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  _IntroScreenState createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void moveToNextPage() {
    int nextPage = _pageController.page!.toInt() + 1;
    if (nextPage < _pages.length) {
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 500), // Smoother duration
        curve: Curves.easeOutQuart, // Smoother curve
      );
    }
  }

  final List<Widget> _pages = [
    const IntroPage(
      image: 'images/image (1).png',
      title: 'Find Trusted Doctor',
      description:
          'Find The Trusted And Best Doctor\n And Share With Friends, Relative.',
    ),
    const IntroPage(
      image: 'images/image (2).png',
      title: 'Choose Best Doctor',
      description: 'Choose The Best Doctor For You.',
    ),
    const IntroPage(
      image: 'images/image (3).png',
      title: 'Easy Appointments',
      description:
          'Easy Appointments And Chat with Doctor \n Personal and Family Solve Health Issue.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: AnimatedGradientBackground(
        child: Stack(
          children: [
            // Removed static white background

            SizedBox(
              height: height,
              width: width,
              child: Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: _pages.length,
                      onPageChanged: (int page) {
                        setState(() {
                          _currentPage = page;
                        });
                      },
                      itemBuilder: (context, index) {
                        return _pages[index];
                      },
                    ),
                  ),
                  // Indicators
                  Container(
                    margin: const EdgeInsets.only(
                        bottom: 150), // Position above buttons
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: _buildPageIndicator(),
                    ),
                  ),
                ],
              ),
            ),

            // Bottom Buttons Area
            Positioned(
              bottom: 30,
              left: 0,
              right: 0,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Primary Button (Next / SignUp)
                  InkWell(
                    onTap: () {
                      if (_currentPage == 2) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignupScreen(),
                            ));
                      } else {
                        moveToNextPage();
                      }
                    },
                    borderRadius: BorderRadius.circular(30),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      height: height * 0.06,
                      width: width * 0.8,
                      decoration: BoxDecoration(
                        gradient: Apptheme.mainGradient, // Use Gradient
                        borderRadius:
                            BorderRadius.circular(30), // Rounded corners
                        boxShadow: [
                          BoxShadow(
                            color: Apptheme.primary.withOpacity(0.4),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          )
                        ],
                      ),
                      child: Center(
                          child: Text(
                        _currentPage == 2 ? "Get Started" : "Next",
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600),
                      )),
                    ),
                  )
                      .animate(
                          target: _currentPage == 2
                              ? 1
                              : 0) // Subtle feedback when state changes
                      .shimmer(
                          delay: 300.ms,
                          duration: 1000.ms,
                          color: Colors.white24),

                  const SizedBox(height: 20),

                  // Secondary Button (Skip / Login)
                  InkWell(
                    onTap: () {
                      if (_currentPage == 2) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SigninScreen(),
                            ));
                      } else {
                        // Skip to last page or Login logic
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SigninScreen(),
                            ));
                      }
                    },
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      height: height * 0.06,
                      width: width * 0.8,
                      decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                              color: Apptheme.primary,
                              width: 2)), // Thicker border
                      child: const Center(
                          child: Text(
                        "Login", // Simplified for consistency
                        style: TextStyle(
                            color: Apptheme.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 16),
                      )),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildPageIndicator() {
    List<Widget> indicators = [];
    for (int i = 0; i < _pages.length; i++) {
      indicators.add(
        _currentPage == i ? _indicator(true) : _indicator(false),
      );
    }
    return indicators;
  }

  Widget _indicator(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 5.0),
      height: 10.0,
      width: isActive ? 25.0 : 10.0, // Elongate active indicator
      decoration: BoxDecoration(
        color: isActive ? Apptheme.primary : Colors.grey.shade400,
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}

class IntroPage extends StatelessWidget {
  final String image;
  final String title;
  final String description;

  const IntroPage({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Image Animation: Scale In + Float
          Image.asset(
            image,
            height: 280.0, // Slightly larger
            fit: BoxFit.contain,
          )
              .animate()
              .scale(duration: 600.ms, curve: Curves.easeOutBack)
              .moveY(
                  begin: 10,
                  end: 0,
                  duration: 2000.ms,
                  curve: Curves.easeInOutSine)
              .shimmer(
                  delay: 2000.ms,
                  duration: 1500.ms,
                  color: Colors.white10), // Subtle shimmer on image

          const SizedBox(height: 40.0),

          // Title Animation: Slide UP + Fade
          Text(
            title,
            style: const TextStyle(
              fontSize: 26.0,
              fontWeight: FontWeight.bold,
              color: Color(0xff2d2d2d),
            ),
            textAlign: TextAlign.center,
          )
              .animate()
              .fadeIn(delay: 300.ms, duration: 500.ms)
              .moveY(begin: 20, end: 0, delay: 300.ms),

          const SizedBox(height: 15.0),

          // Description Animation: Slide UP + Fade (Sequenced)
          Text(
            description,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 16.0,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          )
              .animate()
              .fadeIn(delay: 500.ms, duration: 500.ms)
              .moveY(begin: 20, end: 0, delay: 500.ms),
        ],
      ),
    );
  }
}
