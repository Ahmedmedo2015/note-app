import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubit/cubit/database_cubit.dart';
import 'package:note_app/models/note_model.dart';
import 'package:note_app/widgets/my_text_formfield.dart';

class AddNewNode extends StatefulWidget {
  const AddNewNode({super.key});

  @override
  State<AddNewNode> createState() => _AddNewNodeState();
}

class _AddNewNodeState extends State<AddNewNode> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add New Note"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            MyTextFormField(
              hint: "TiTle",
              icon: Icon(Icons.edit),
              controller: _titleController,
            ),
            MyTextFormField(
              hint: "Description",
              icon: Icon(Icons.edit),
              controller: _descriptionController,
            ),
            MyTextFormField(
              hint: "Date",
              icon: Icon(Icons.date_range),
              controller: _dateController,
            ),
            BlocConsumer<DatabaseCubit, DatabaseState>(
              listener: (context, state) {},
              builder: (context, state) {
                var cubit = DatabaseCubit.get(context);
                return state is InsertNoteLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          maximumSize: const Size(double.infinity, 55),
                          backgroundColor: Colors.red,
                        ),
                        onPressed: () {
                          NoteModel note = NoteModel(
                            title: _titleController.text,
                            desc: _descriptionController.text,
                            date: _dateController.text,
                            status: 0,
                          );
                          cubit.insertNewNote(note);
                        },
                        child: Text(
                          "+Add",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
              },
            ),
          ],
        ),
      ),
    );
  }
}
