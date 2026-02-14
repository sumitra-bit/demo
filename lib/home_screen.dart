import 'package:flutter/material.dart';
import 'package:notekit/addnotes.dart';
import 'package:notekit/check_list.dart';
import 'package:notekit/database/notes_database.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<StatefulWidget> createState() {
    return HomescreenState();
  }
}

class HomescreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> notes = [];

  Future<void> loadNotes() async {
    final data = await NotesDatabase.instance.getNotes();

    setState(() {
      notes = data;
    });
  }

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  @override
  Widget build(context) {
    return Scaffold(
      appBar: AppBar(title: const Text("NoteKit")),
      body: notes.isEmpty
          ? const Center(child: Text("No notes yet"))
          : ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                if (index < notes.length) {
                  return Expanded(
                    child: Card(
                      child: ListTile(
                        title: Text(notes[index]['title']!),
                        subtitle: Text(notes[index]['content']!),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // DELETE BUTTON
                            IconButton(
                              onPressed: () async {
                                await NotesDatabase.instance.deleteNote(
                                  notes[index]['id'],
                                );
                                loadNotes();
                              },
                              icon: Icon(Icons.delete),
                            ),
                            // EDIT BUTTON
                            IconButton(
                              onPressed: () async {
                                final result = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        Addnotes(note: notes[index]),
                                  ),
                                );
                                if (result == true) {
                                  loadNotes();
                                }
                              },
                              icon: Icon(Icons.edit),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }
              },
            ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showBottomSheet(
            context: context,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),

            builder: (_) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFB300),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                // FOR ADD NOTE BUTTON
                ListTile(
                  leading: Icon(Icons.text_fields),
                  title: Text("Text"),
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Addnotes()),
                    );

                    if (result == true) {
                      loadNotes();
                    }
                  },
                ),
                ListTile(
                  leading: Icon(Icons.checklist),
                  title: Text("List"),
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CheckLists()),
                    );
                    if (result == true) {
                      //loadchecklist();
                    }
                  },
                ),
              ],
            ),
          );
        },
        label: const Icon(Icons.add),
      ),
    );
  }
}
