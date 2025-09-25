import 'package:flutter/material.dart';
import 'package:firstone/navbar/shell.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _page = 0;

  final List<Widget> _pages = [
    // panel 1
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/images/logooo.png', width: 150, height: 150),
        const SizedBox(height: 24),
        const Text('Welcome to Yeshua High School',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Jesus, Our Perfect Example',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    ),
    // panel 2
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Icon(Icons.computer, size: 120, color: Colors.white),
        SizedBox(height: 24),
        Text('Blended Learning',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        SizedBox(height: 12),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'We combine both online and physical learning for a flexible experience, preparing our kids for the future.',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    ),
    // panel 3
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Icon(Icons.group, size: 120, color: Colors.white),
        SizedBox(height: 24),
        Text('Purpose Driven',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        SizedBox(height: 12),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'In Yeshua High School, we nurture each student\'s unique talents and guide them to discover their God given purpose in life.',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    ),
  ];

  void _goToMainShell() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Background color consistent with app theme
    return Scaffold(
      backgroundColor: const Color(0xFF991b1b),
      body: SafeArea(
        child: Column(
          children: [
            // top row: Skip button
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: _goToMainShell,
                child:
                    const Text('Skip', style: TextStyle(color: Colors.white)),
              ),
            ),

            // page view (panels)
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (_, i) {
                  return Center(child: _pages[i]);
                },
              ),
            ),

            // dots indicator (CENTERED) + Next/Get Started button
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
              child: Row(
                children: [
                  // Expanded area for centered dots
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_pages.length, (i) {
                        final bool active = i == _page;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          width: 8, // fixed size
                          height: 8, // fixed size
                          decoration: BoxDecoration(
                            color: active ? Colors.white : Colors.white54,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: active
                                ? [
                                    BoxShadow(
                                      color: Colors.white.withOpacity(0.35),
                                      blurRadius: 8,
                                      spreadRadius: 1,
                                    )
                                  ]
                                : null,
                          ),
                        );
                      }),
                    ),
                  ),

                  // Next or Get Started button aligned at the right
                  ElevatedButton(
                    onPressed: () {
                      if (_page < _pages.length - 1) {
                        _pageController.animateToPage(
                          _page + 1,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        _goToMainShell();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF991b1b),
                    ),
                    child: Text(_page < _pages.length - 1 ? 'Next' : 'Go'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
