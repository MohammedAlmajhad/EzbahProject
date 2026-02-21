// ignore: depend_on_referenced_packages
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/episode_model.dart';

class Database {
  final supabase = Supabase.instance.client;

  Future<void> signUp({required String email, required String password}) async {
    await supabase.auth.signUp(email: email, password: password);
  }

  Future<void> login({required String email, required String password}) async {
    await supabase.auth.signInWithPassword(email: email, password: password);
  }

  Future<List<Episode>> getEpisodes() async {
    final data = await supabase.from("episodes").select();
    return (data as List).map((e) => Episode.fromJson(e)).toList();
  }

  Future<void> addEpisode({
    required String title,
    required String description,
    required String imageUrl,
    required String youtubeUrl,
  }) async {
    await supabase.from("episodes").insert({
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'youtube_url': youtubeUrl,
    });
  }
}
