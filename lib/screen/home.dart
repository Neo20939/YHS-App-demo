import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Page controller for the horizontal news carousel
  final PageController _newsController = PageController(viewportFraction: 0.92);

  // index of the currently visible news card (for the dots indicator)
  int _currentNewsIndex = 0;

  // Replace these with your actual asset file names and text
  final List<Map<String, String>> _news = [
    {
      'image': 'assets/images/news1.jpg',
      'title': '20th Anniversary',
      'subtitle':
          'Join us as we celebrate 20 years of excellence at Yeshua High School.'
    },
    {
      'image': 'assets/images/news2.jpg',
      'title': 'Prefects Election',
      'subtitle': 'Coming soon 👀👀'
    },
    {
      'image': 'assets/images/news3.png',
      'title': 'Mid Term Exams',
      'subtitle':
          'Mid Term Exams start next month. Prepare well and do your best!'
    },
  ];

  @override
  void dispose() {
    _newsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color bodyColor = Color(0xFFC08081); // #c08081
    return Container(
      color: bodyColor,
      child: SingleChildScrollView(
        // Keep the page vertically scrollable so shell can detect scrolls
        child: Center(
          child: Column(
            children: [
              Card(
                margin: const EdgeInsets.all(16.0),

                color: const Color(0xFFA05253), // 👈 Darker background
                elevation: 4, // Optional: subtle shadow for depth
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'Welcome to Yeshua High School',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white, // 👈 White text for contrast
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              // Big News & Updates section
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Featured News & Updates',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 12),

                    // The swipable news carousel container
                    SizedBox(
                      height: 220,
                      child: PageView.builder(
                        controller: _newsController,
                        itemCount: _news.length,
                        onPageChanged: (index) =>
                            setState(() => _currentNewsIndex = index),
                        itemBuilder: (context, index) {
                          final item = _news[index];
                          return Padding(
                            padding: const EdgeInsets.only(right: 12.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  // Background image
                                  Image.asset(
                                    item['image']!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (ctx, err, stack) =>
                                        Container(
                                      color: Colors.grey[300],
                                      alignment: Alignment.center,
                                      child: const Icon(Icons.broken_image,
                                          size: 48, color: Colors.white70),
                                    ),
                                  ),

                                  // Gradient overlay for text readability
                                  Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Colors.transparent,
                                          const Color.fromARGB(101, 202, 15, 15)
                                              .withOpacity(0.55),
                                        ],
                                      ),
                                    ),
                                  ),

                                  // Title & subtitle aligned bottom-left
                                  Positioned(
                                    left: 12,
                                    right: 12,
                                    bottom: 12,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          item['title'] ?? '',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          item['subtitle'] ?? '',
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 13,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Dots indicator centered under the carousel
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_news.length, (i) {
                        final bool active = i == _currentNewsIndex;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          width: active ? 10 : 8,
                          height: active ? 10 : 8,
                          decoration: BoxDecoration(
                            color: active
                                ? const Color(0xFF991b1b)
                                : Colors.grey.shade400,
                            shape: BoxShape.circle,
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Card(
                margin: const EdgeInsets.all(16.0),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: const [
                      Text(
                        'Yeshua High School is dedicated to providing quality education and fostering a nurturing environment for all students.',
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(
                height: 30,
              ),

              SizedBox(
                height: 250,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                      decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: const DecorationImage(
                      image: AssetImage('assets/images/Picture for home.webp'),
                      fit: BoxFit.contain,
                    ),
                  )),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  // Navigate to About page
                  // Assuming you have a named route set up for About
                  Navigator.pushNamed(context, '/about');
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: const Color.fromARGB(255, 170, 6, 6),
                  backgroundColor: const Color.fromARGB(255, 226, 3, 3),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  textStyle: const TextStyle(fontSize: 20),
                ),
                child: const Text('Take a Virtual Tour'),
              ),
              const SizedBox(height: 20),

              Card(
                margin: const EdgeInsets.all(16.0),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'We are dedicated to providing quality education and fostering a nurturing environment for all students.',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
