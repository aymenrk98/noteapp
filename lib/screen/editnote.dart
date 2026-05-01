import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:noteapp/models/note.dart';

class Editnote extends StatefulWidget {
  final Note note;

  const Editnote({super.key, required this.note, required int index});

  @override
  State<Editnote> createState() => _EditnoteState();
}

class _EditnoteState extends State<Editnote> {
  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController(text: widget.note.title);
    final descController = TextEditingController(text: widget.note.description);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Edit Note',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 18,
            letterSpacing: 0,
            height: 1.3,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () {
              final updateNote = Note(
                title: titleController.text.trim(),
                description: descController.text.trim(),
              );
              Navigator.pop(context, updateNote);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 18,
                letterSpacing: 0,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descController,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                height: 1.4,
                letterSpacing: 0,
              ),
              maxLines: null,
            ),
          ],
        ),
      ),
    );
  }
}
