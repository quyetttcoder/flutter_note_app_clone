import 'package:flutter/material.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  late TextEditingController _titleController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back, color: Colors.white, size: 25),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.pop(context, {
                      'title': _titleController.text,
                      'createdAt': DateTime.now(),
                    });
                  },
                  icon: Icon(Icons.done, color: Colors.white, size: 25),
                ),
              ],
            ),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: "Tiêu đề",
                hintStyle: TextStyle(
                  fontSize: 25,
                  color: Colors.white54,
                  fontWeight: FontWeight.bold,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
              ),
              style: TextStyle(fontSize: 25, color: Colors.white),
              cursorColor: Colors.amber,
            ),
          ],
        ),
      ),
    );
  }
}
