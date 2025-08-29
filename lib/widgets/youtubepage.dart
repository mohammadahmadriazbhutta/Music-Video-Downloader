import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:youtube_api/widgets/theme/typoogarphy.dart';

import 'homepage.dart';

class YouTubePage extends StatefulWidget {
  const YouTubePage({super.key});

  @override
  State<YouTubePage> createState() => _YouTubePageState();
}

class _YouTubePageState extends State<YouTubePage> {
  final TextEditingController _urlController = TextEditingController();

  String title = "";
  String thumbnailUrl = "";
  bool isLoading = false;

  Future<void> fetchVideoInfo() async {
    final url = _urlController.text.trim();
    if (url.isEmpty) return;

    setState(() => isLoading = true);

    try {
      final oEmbedUrl = "https://www.youtube.com/oembed?url=$url&format=json";
      final res = await http.get(Uri.parse(oEmbedUrl));

      if (res.statusCode == 200) {
        final data = json.decode(res.body);

        setState(() {
          title = data["title"] ?? "Unknown";
          thumbnailUrl = data["thumbnail_url"] ?? "";
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("❌ Failed: ${res.statusCode}")));
      }
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("❌ Error: $e")));
    }
  }

  void _showDownloadOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Choose Quality",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 20),

              // Audio options
              _buildDownloadTile("MP3 Audio", "144 kbps"),
              _buildDownloadTile("MP3 Audio", "320 kbps"),

              const Divider(),

              _buildDownloadTile("Video", "360p"),
              _buildDownloadTile("Video", "480p"),
              _buildDownloadTile("Video", "720p HD"),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDownloadTile(String type, String quality) {
    return ListTile(
      leading: Icon(
        type == "Video" ? Icons.video_library : Icons.music_note,
        color: Colors.deepPurple,
      ),
      title: Text("$type ($quality)"),
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("⬇️ Started downloading $type $quality")),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("YouTube Downloader"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const HomePage()),
              (route) => false,
            );
          },
        ),

        backgroundColor: Colors.deepPurple,
      ),
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade50, Colors.cyan.shade50],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Input Field
                TextField(
                  controller: _urlController,
                  decoration: InputDecoration(
                    hintText: "Enter YouTube Video Url",
                    hintStyle: TextStyle(color: Colors.blue.shade200),
                    prefixIcon: const Icon(Icons.link, color: Colors.red),
                    filled: true,
                    fillColor: Colors.blue.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                Text(
                  "HOW TO DOWNLOAD?",
                  style: AppTypography.title.copyWith(color: Colors.redAccent),
                ),
                const SizedBox(height: 20),

                _buildStep(
                  "01",
                  "COPY LINK",
                  "Open YouTube → Share → Copy Link",
                ),
                _buildStep(
                  "02",
                  "PASTE IT ABOVE",
                  "Paste the link in above field",
                ),
                _buildStep(
                  "03",
                  "CLICK FETCH",
                  "Video info will be shown below",
                ),
                _buildStep(
                  "04",
                  "SELECT QUALITY",
                  "Choose audio/video to download",
                ),

                const SizedBox(height: 30),

                Center(
                  child: ElevatedButton(
                    onPressed: fetchVideoInfo,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Fetch Info",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Show result
                if (isLoading)
                  const Center(child: CircularProgressIndicator())
                else if (title.isNotEmpty)
                  Column(
                    children: [
                      if (thumbnailUrl.isNotEmpty)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(thumbnailUrl, height: 200),
                        ),
                      const SizedBox(height: 10),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 20),

                      ElevatedButton.icon(
                        onPressed: _showDownloadOptions,
                        icon: const Icon(Icons.download, color: Colors.white),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 15,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        label: const Text(
                          "Download",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStep(String step, String title, String desc) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: Colors.deepPurple,
              child: Text(
                step,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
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
