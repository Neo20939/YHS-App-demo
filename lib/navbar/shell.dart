import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:animations/animations.dart';

import 'package:firstone/screen/home.dart';
import 'package:firstone/screen/about.dart';
import 'package:firstone/screen/contactus.dart';
import 'package:firstone/screen/aichatbot.dart';
import 'package:url_launcher/url_launcher.dart';

class MainShell extends StatefulWidget {
  const MainShell({Key? key}) : super(key: key);

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    Home(),
    About(),
    ContactUs(),
  ];

  final List<String> _titles = const [
    'Home',
    'About',
    'Contact Us',
  ];

  void _selectIndex(int index) {
    setState(() => _selectedIndex = index);
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final double edgeWidth = MediaQuery.of(context).size.width * 0.15;

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        backgroundColor: Colors.white,
        centerTitle: true,
        foregroundColor: Colors.black,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF991b1b)),
              child: Text(
                'Yeshua High School',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () => _selectIndex(0),
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About'),
              onTap: () => _selectIndex(1),
            ),
            ListTile(
              leading: const Icon(Icons.contact_mail),
              title: const Text('Contact Us'),
              onTap: () => _selectIndex(2),
            ),
            ListTile(
              leading: const Icon(Icons.picture_in_picture_sharp),
              title: const Text('Gallery'),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
            ),
            ListTile(
              leading: const Icon(Icons.school),
              title: const Text("Portal"),
              onTap: () async {
                // Close drawer first
                Navigator.of(context).pop();

                // Full URL with https:// (required for web)
                const String portalUrl = 'https://www.edalafsms4.com';

                final Uri uri = Uri.parse(portalUrl);

                if (await canLaunchUrl(uri)) {
                  await launchUrl(
                    uri,
                    mode: LaunchMode.externalApplication, // Opens in browser
                  );
                } else {
                  // Show error if it fails
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Could not open $portalUrl')),
                  );
                }
              },
            ),

            // AI Assistant route
            ListTile(
              leading: const Icon(Icons.chat_bubble_outline),
              title: const Text('AI Assistant'),
              onTap: () {
                Navigator.of(context).pop(); // close drawer
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AiChatBotScreen()),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.of(context).pop();
                // TODO: implement logout behaviour (sign out, navigate to login)
              },
            ),
          ],
        ),
      ),
      drawerEnableOpenDragGesture: true,
      drawerEdgeDragWidth: edgeWidth,

      body: PageTransitionSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, primaryAnimation, secondaryAnimation) {
          return FadeThroughTransition(
            animation: primaryAnimation,
            secondaryAnimation: secondaryAnimation,
            child: child,
          );
        },
        child: KeyedSubtree(
          key: ValueKey<int>(_selectedIndex),
          child: _pages[_selectedIndex],
        ),
      ),

      // 👇 Fixed, compact, non-animated bottom navbar
      bottomNavigationBar: SafeArea(
        child: GNav(
          selectedIndex: _selectedIndex,
          onTabChange: (index) => setState(() => _selectedIndex = index),
          backgroundColor:
              const Color.fromARGB(255, 39, 28, 28), // Dark background
          color: Colors.white, // Inactive icon color
          activeColor: Colors.white, // Active icon color (same, but scaled)
          tabBackgroundColor: Colors.transparent, // 👈 No background highlight
          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
          tabBorderRadius: 0,
          tabMargin: EdgeInsets.zero,
          tabs: [
            _buildScaledTab(
              icon: Icons.home,
              index: 0,
              currentIndex: _selectedIndex,
            ),
            _buildScaledTab(
              icon: Icons.info,
              index: 1,
              currentIndex: _selectedIndex,
            ),
            _buildScaledTab(
              icon: Icons.contact_page,
              index: 2,
              currentIndex: _selectedIndex,
            ),
          ],
        ),
      ),
    );
  }

  GButton _buildScaledTab({
    required IconData icon,
    required int index,
    required int currentIndex,
  }) {
    final bool isSelected = index == currentIndex;
    final double scale = isSelected ? 1.2 : 1.0; // Scale up if selected

    return GButton(
      icon: icon,
      text: '', // No text label
      iconSize: 24 * scale, // Scale the icon size
      gap: 0, // No gap since there's no text
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    );
  }
}
