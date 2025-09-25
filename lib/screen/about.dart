import 'package:flutter/material.dart';
import 'package:firstone/screen/contactus.dart';

class About extends StatefulWidget {
  const About({super.key});

  @override
  State<About> createState() => _AboutState();
}

class _AboutState extends State<About> {
  // Replace these sample staff entries with your real staff data.
  final List<Map<String, String>> _staff = [
    {
      'name': 'Mrs Simisola Adigun',
      'role': 'Founder/ Executive Director',
      'image': 'assets/images/staff1.png'
    },
    {
      'name': 'Pastor Timilehin Adigun',
      'role': 'Director',
      'image': 'assets/images/staff2.png'
    },
    {
      'name': 'Mr Olajide Dada',
      'role': 'Quality Assurance Manager',
      'image': 'assets/images/staff3.png'
    },
    {
      'name': 'Mrs Bosede Ariyo',
      'role': 'Principal',
      'image': 'assets/images/staff4.png'
    },
    {
      'name': 'Mr Daniel',
      'role': 'Head of School: Senior',
      'image': 'assets/images/staff5.png'
    },
    {
      'name': 'Mrs Adesanya',
      'role': 'Head of School: Junior',
      'image': 'assets/images/staff6.png'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scrollable body
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header / short intro
              const Text(
                'Welcome to Yeshua High School',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Yeshua High School is dedicated to providing quality education and fostering a nurturing environment for all students.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),

              // Gallery section - horizontal scroll of showcase images
              const Text('Gallery',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              SizedBox(
                height: 150,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 5, // change to number of gallery images you have
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final imgPath =
                        'assets/images/gallery/gallery${index + 1}.png';
                    return GestureDetector(
                      onTap: () {
                        // optional: open full screen preview
                        showDialog(
                          context: context,
                          builder: (_) => Dialog(
                            child: InteractiveViewer(
                              child: Image.asset(
                                imgPath,
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => Container(
                                  color: Colors.grey[200],
                                  width: 250,
                                  height: 150,
                                  alignment: Alignment.center,
                                  child: const Icon(Icons.broken_image),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          imgPath,
                          width: 220,
                          height: 150,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 220,
                            height: 150,
                            color: Colors.grey[300],
                            alignment: Alignment.center,
                            child: const Icon(Icons.image,
                                size: 36, color: Colors.white70),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Vision & Mission
              const Text('Vision',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Card(
                color: Colors.white,
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: const Text(
                    'To be an institution that will be rated among the best in Nigeria, Africa and the world at large in terms of Godliness, Academic Excellence an Entrepreneurship',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text('Mission',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Card(
                color: Colors.white,
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: const Text(
                    'To help our students discover and fulfil God\'s purpose for their lives through discipline, blended learning and skill acquisition in partnership with the home',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Collapsible staff bar (ExpansionTile)
              ExpansionTile(
                leading: const Icon(Icons.group),
                title: const Text('Our Staff',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                childrenPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                children: [
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _staff.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 3 / 4,
                    ),
                    itemBuilder: (context, i) {
                      final item = _staff[i];
                      return Card(
                        elevation: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 36,
                                backgroundImage: AssetImage(item['image']!),
                                onBackgroundImageError: (_, __) {},
                                backgroundColor: Colors.grey[300],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                item['name'] ?? '',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item['role'] ?? '',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.black54),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: () {
                      // optional: navigate to a full staff page
                    },
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('View all staff'),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Contact / CTA
              Center(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const ContactUs()));
                  },
                  icon: const Icon(Icons.contact_mail),
                  label: const Text('Contact Us'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF991b1b),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
