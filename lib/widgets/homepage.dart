import 'package:flutter/material.dart';

import 'Tiktok.dart';
import 'instapage.dart';
import 'spotify.dart';
import 'youtubepage.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkTheme = false;

  void toggleTheme() {
    setState(() {
      isDarkTheme = !isDarkTheme;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isDarkTheme ? ThemeData.dark() : ThemeData.light(),
      home: HomePage(onThemeChanged: toggleTheme, isDark: isDarkTheme),
    );
  }
}

class HomePage extends StatelessWidget {
  final VoidCallback? onThemeChanged;
  final bool isDark;

  const HomePage({super.key, this.onThemeChanged, this.isDark = false});

  @override
  Widget build(BuildContext context) {
    final List<Color> cardColors = [
      Colors.red,
      Colors.blue,
      Colors.black,
      Colors.deepPurpleAccent,
    ];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.pink.shade50, Colors.purple.shade100],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Text(
              "🎵 Music Downloader",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              "Pick a platform to get started",
              style: TextStyle(fontSize: 16, color: Colors.deepPurpleAccent),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                children: [
                  _platformCard(Icons.play_arrow, 'YouTube', cardColors[0], () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const YouTubePage(),
                      ),
                    );
                  }),
                  _platformCard(Icons.music_note, 'Spotify', cardColors[1], () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SpotifyPage(),
                      ),
                    );
                  }),
                  _platformCard(
                    Icons.video_library,
                    'TikTok',
                    cardColors[2],
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TiktokPage(),
                        ),
                      );
                    },
                  ),
                  _platformCard(
                    Icons.camera_alt,
                    'Instagram',
                    cardColors[3],
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const InstagramPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  const SettingsPage(onThemeChanged: null, isDark: false),
            ),
          );
        },
        backgroundColor: Colors.red,
        child: const Icon(Icons.settings),
      ),
    );
  }

  Widget _platformCard(
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 6,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [color.withOpacity(0.8), color.withOpacity(0.5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 50, color: Colors.white),
              const SizedBox(height: 15),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  final VoidCallback? onThemeChanged;
  final bool isDark;

  const SettingsPage({super.key, this.onThemeChanged, this.isDark = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.red,
      ),
      body: ListView(
        children: [
          _buildSettingItem(
            icon: Icons.photo_album,
            title: 'Gallery',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.slow_motion_video,
            title: 'Status Saver',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.language,
            title: 'Change Language',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.palette,
            title: 'Theme',
            onTap: () {
              // Theme toggle karen
              final parentState = context
                  .findAncestorStateOfType<_MyAppState>();
              if (parentState != null) {
                parentState.toggleTheme();
              }
            },
          ),
          _buildSettingItem(icon: Icons.apps, title: 'More Apps', onTap: () {}),
          _buildSettingItem(
            icon: Icons.share,
            title: 'Share with Friends',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.star,
            title: 'Rate this App',
            onTap: () {},
          ),
          const Divider(),
          _buildSettingItem(
            icon: Icons.help,
            title: 'How to Use',
            onTap: () {},
          ),
          _buildSettingItem(
            icon: Icons.feedback,
            title: 'Feedback',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.red),
      title: Text(
        title,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}
