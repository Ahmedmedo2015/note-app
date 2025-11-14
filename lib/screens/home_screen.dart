import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubit/cubit/database_cubit.dart';
import 'package:note_app/screens/add_new_node.dart';
import 'package:note_app/widgets/note_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade100,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            top: 20,
            right: 20,
            bottom: 10,
            left: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                     borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    hintText: "Search...",
                    prefixIcon: Icon(Icons.search)),
              ),
              const SizedBox(
                height: 20,
              ),
              Text(
                "All ToDos",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              BlocConsumer<DatabaseCubit, DatabaseState>(
                listener: (context, state) {
                  if (state is UpdateNoteSuccessfully) {
                    ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content:Text(
                      "Note status updated",
                    ) ,
                    ),
                    );
                  }
                  if (state is DeleteNoteSuccessfully) {
                    DatabaseCubit.get(context).getAllData();
                  }
                },
                builder: (context, state) {
                  var cubit = DatabaseCubit.get(context);
                  if (state is GetAllNotesLoading) {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  } else {
                    return Expanded(
                      child: ListView.builder(
                        itemBuilder: (context, index) {
                          return NoteCard(
                            note: cubit.allNotes[index],
                          );
                        },
                        itemCount: cubit.allNotes.length,
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        onPressed: () {
          Navigator.push(context,MaterialPageRoute(builder: (context) => const AddNewNode()));
        },
        child: Icon(
          Icons.add,
        color: Colors.white,
        ),
      ),
    );
  }
}
