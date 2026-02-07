import 'package:flutter/material.dart';
import 'package:supabase_test/models/notes.dart';
import 'package:supabase_test/service/supabase_notes_service.dart';


class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final service = SupabaseNotesService();
  late Future<List<Notes>> _notes;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Supabase CRUD")),
      body: FutureBuilder<List<Notes>>(
        future: _notes,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final notes = snapshot.data!;

          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, i) {
              final note = notes[i];
              return ListTile(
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

  void _showForm({Notes? note}) {
    final titleC = TextEditingController(text: note?.title ?? '');
    final descC = TextEditingController(text: note?.description ?? '');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(note == null ? "Tambah Note" : "Edit Note"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleC, decoration: const InputDecoration(labelText: "Title")),
            TextField(controller: descC, decoration: const InputDecoration(labelText: "Description")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Batal")),
          ElevatedButton(
            onPressed: () async {
              if (note == null) {
                await service.createNote(titleC.text, descC.text);
              } else {
                await service.updateNote(note.id, titleC.text, descC.text);
              }
              Navigator.pop(context);
              _refresh();
            },
            child: const Text("Simpan"),
          )
        ],
      ),
    );
  }
}
