import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../models/episode_model.dart';
import 'package:url_launcher/url_launcher.dart';

class EpisodeDetailsScreen extends StatelessWidget {
  final Episode episode;

  const EpisodeDetailsScreen({super.key, required this.episode});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(episode.title),
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                episode.imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                height: 200,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              episode.description,
              style: const TextStyle(fontSize: 16),
            ),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () async {
                final url = episode.youtubeUrl;
                if (await canLaunch(url)) {
                  await launch(url);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("لا يمكن فتح الرابط")),
                  );
                }
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text("شاهد الحلقة على يوتيوب"),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: const Color.fromARGB(255, 255, 255, 255),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
