import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test/models/notes.dart';

class SupabaseNotesService {
  final _client = Supabase.instance.client;

  // CREATE
  Future<void> createNote(String title, String description) async {
    await _client.from('notes').insert({
      'title': title,
      'description': description,
    });
  }

  // READ
  Future<List<Notes>> getNotes() async {
    final data = await _client
        .from('notes')
        .select()
        .order('created_at', ascending: false);

    return (data as List).map((e) => Notes.fromJson(e)).toList();
  }

  // UPDATE
  Future<void> updateNote(String id, String title, String description) async {
    await _client
        .from('notes')
        .update({'title': title, 'description': description})
        .eq('id', id);
  }

  // DELETE
  Future<void> deleteNote(String id) async {
    await _client.from('notes').delete().eq('id', id);
  }
}
