import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_test/models/notes.dart';
import 'package:supabase_test/models/notes_image.dart';
import 'package:supabase_test/service/supabase_notes_image_service.dart';
import 'package:supabase_test/service/supabase_notes_service.dart';

class NotesPageImage extends StatefulWidget {
  const NotesPageImage({super.key});

  @override
  State<NotesPageImage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPageImage> {
  final service = SupabaseNotesImageService();
  late Future<List<NotesImage>> _notes;

  @override
  void initState() {
    super.initState();
    _notes = service.getNotes();
  }

  void _refresh() {
    setState(() {
      _notes = service.getNotes();
    });
  }

  File? selectedImage;

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        selectedImage = File(picked.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Supabase CRUD")),
      body: FutureBuilder<List<NotesImage>>(
        future: _notes,
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return const Center(child: CircularProgressIndicator());

          final notes = snapshot.data!;

          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, i) {
              final note = notes[i];
              return Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (note.imageUrl != null)
                      Image.network(
                        note.imageUrl!,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),

                    ListTile(
                      title: Text(note.title),
                      subtitle: Text(note.description),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => _showForm(note: note),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () async {
                              await service.deleteNote(note.id);
                              _refresh();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showForm({NotesImage? note}) {
    final titleC = TextEditingController(text: note?.title ?? '');
    final descC = TextEditingController(text: note?.description ?? '');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(note == null ? "Tambah Note" : "Edit Note"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleC,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: descC,
              decoration: const InputDecoration(labelText: "Description"),
            ),

            const SizedBox(height: 10),

            if (selectedImage != null) Image.file(selectedImage!, height: 120),

            TextButton.icon(
              onPressed: pickImage,
              icon: const Icon(Icons.image),
              label: const Text("Pilih Gambar"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (note == null) {
                await service.createNote(
                  titleC.text,
                  descC.text,
                  selectedImage,
                );
              } else {
                await service.updateNote(
                  note.id,
                  titleC.text,
                  descC.text,
                  selectedImage,
                  note.imageUrl,
                );
              }
              Navigator.pop(context);
              _refresh();
            },
            child: const Text("Simpan"),
          ),
        ],
      ),
    );
  }
}
