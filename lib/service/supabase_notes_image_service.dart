import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test/models/notes_image.dart';

class SupabaseNotesImageService {
  final _client = Supabase.instance.client;

  Future<void> deleteImageFromStorage(String imageUrl) async {
    final uri = Uri.parse(imageUrl);

    final fileName = uri.pathSegments.last;

    await _client.storage.from('note-images').remove([fileName]);
 }

  /// Upload gambar ke Supabase Storage
  Future<String?> uploadImage(File imageFile) async {
    final fileName =
        '${DateTime.now().millisecondsSinceEpoch}${path.extension(imageFile.path)}';

    await _client.storage.from('note-images').upload(fileName, imageFile);

    final imageUrl =
        _client.storage.from('note-images').getPublicUrl(fileName);

    return imageUrl;
  }

  Future<void> createNote(
      String title, String description, File? imageFile) async {
    String? imageUrl;

    if (imageFile != null) {
      imageUrl = await uploadImage(imageFile);
    }

    await _client.from('notes').insert({
      'title': title,
      'description': description,
      'image_url': imageUrl,
    });
  }

   Future<List<NotesImage>> getNotes() async {
    final data = await _client
        .from('notes')
        .select()
        .order('created_at', ascending: false);

    return (data as List).map((e) => NotesImage.fromJson(e)).toList();
  }

  Future<void> updateNote(
      String id, String title, String description, File? imageFile, String? oldImageUrl)  async {
    String? imageUrl;

    if (imageFile != null) {

      if(oldImageUrl != null && oldImageUrl.isNotEmpty) {
        await deleteImageFromStorage(oldImageUrl);
      }

      imageUrl = await uploadImage(imageFile);
    }

    await _client.from('notes').update({
      'title': title,
      'description': description,
      if (imageUrl != null) 'image_url': imageUrl,
    }).eq('id', id);
  }

   Future<void> deleteNote(String id) async {
    await _client.from('notes').delete().eq('id', id);
  }
}
