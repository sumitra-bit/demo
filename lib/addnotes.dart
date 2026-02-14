import 'package:flutter/material.dart';
import 'package:notekit/database/notes_database.dart';

class Addnotes extends StatefulWidget {
  const Addnotes({super.key, this.note});
  final Map<String, dynamic>? note;
  @override
  State<StatefulWidget> createState() {
    return AddnoteScreen();
  }
}

class AddnoteScreen extends State<Addnotes> {
  TextEditingController titleController = TextEditingController();
  TextEditingController contentController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      titleController.text = widget.note!['title'];
      contentController.text = widget.note!['content'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("add note")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 10),
            TextField(
              controller: titleController,
              decoration: InputDecoration(hintText: "Title"),
            ),
            SizedBox(height: 5),
            TextField(
              controller: contentController,
              decoration: InputDecoration(hintText: "Content"),
              maxLines: 5,
            ),
            SizedBox(height: 10),
            FloatingActionButton.extended(
              onPressed: () async {
                await NotesDatabase.instance.insertNotes({
                  'title': titleController.text,
                  'content': contentController.text,
                });
                Navigator.pop(context, true);
              },

              hoverColor: const Color.fromARGB(255, 161, 134, 143),
              label: Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
