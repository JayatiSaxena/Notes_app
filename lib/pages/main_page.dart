import 'package:flutter/material.dart';

import '../models/note.dart';
import '../services/note_service.dart';
import 'add_edit_note_page.dart';
import 'profile_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  List<Note> notes = [];

  bool isLoading = true;

  final List<String> dropdownOptions = ['Date Modified', 'Date Created'];

  late String dropdownValue = dropdownOptions.first;

  @override
  void initState() {
    super.initState();

    _loadNotes();
  }

  Future<void> _loadNotes() async {
    try {
      final data = await NoteService.getNotes();

      setState(() {
        notes = data;

        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> _deleteNote(String id) async {
    try {
      await NoteService.deleteNote(id);

      _loadNotes();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> _openAddEditPage({Note? note}) async {
    final result = await Navigator.push(
      context,

      MaterialPageRoute(builder: (_) => AddEditNotePage(note: note)),
    );

    if (result == true) {
      _loadNotes();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.transparent,

        elevation: 0,

        surfaceTintColor: Colors.transparent,

        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              "My Notes 📝",

              style: TextStyle(
                fontSize: 24,

                fontWeight: FontWeight.bold,

                color: Colors.black,
              ),
            ),

            Text(
              "Organize your thoughts",

              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,

                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            },

            icon: const CircleAvatar(
              backgroundColor: Colors.deepPurple,

              child: Icon(Icons.person, color: Colors.white),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepPurple,

        onPressed: () => _openAddEditPage(),

        icon: const Icon(Icons.add, color: Colors.white),

        label: const Text("New Note", style: TextStyle(color: Colors.white)),
      ),

      body: Padding(
        padding: const EdgeInsets.all(18),

        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Search notes...",

                prefixIcon: const Icon(Icons.search),

                filled: true,

                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),

                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 18),

            Row(
              children: [
                const Icon(Icons.sort),

                const SizedBox(width: 8),

                DropdownButton<String>(
                  value: dropdownValue,

                  underline: const SizedBox(),

                  items: dropdownOptions
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),

                  onChanged: (value) {
                    setState(() {
                      dropdownValue = value!;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 10),

            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : notes.isEmpty
                  ? const Center(
                      child: Text(
                        "No notes yet 📝",

                        style: TextStyle(fontSize: 18),
                      ),
                    )
                  : GridView.builder(
                      itemCount: notes.length,

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,

                            crossAxisSpacing: 16,

                            mainAxisSpacing: 16,

                            childAspectRatio: .75,
                          ),

                      itemBuilder: (context, index) {
                        final note = notes[index];

                        return Card(
                          elevation: 10,

                          color: Colors.white,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),

                          child: Padding(
                            padding: const EdgeInsets.all(16),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  note.title,

                                  maxLines: 2,

                                  overflow: TextOverflow.ellipsis,

                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 17,
                                  ),
                                ),

                                const SizedBox(height: 10),

                                Expanded(
                                  child: Text(
                                    note.content,

                                    maxLines: 5,

                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),

                                Row(
                                  children: [
                                    Text(
                                      "${note.createdAt.day}/${note.createdAt.month}/${note.createdAt.year}",

                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 12,
                                      ),
                                    ),

                                    const Spacer(),

                                    // Edit Button
                                    IconButton(
                                      onPressed: () {
                                        _openAddEditPage(note: note);
                                      },

                                      icon: const Icon(
                                        Icons.edit_outlined,

                                        color: Colors.deepPurple,
                                      ),
                                    ),

                                    // Delete Button
                                    IconButton(
                                      onPressed: () {
                                        _deleteNote(note.id);
                                      },

                                      icon: const Icon(
                                        Icons.delete_outline,

                                        color: Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
