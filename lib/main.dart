import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'models/todo_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TodoModelAdapter());
  await Hive.openBox<TodoModel>("box");
  runApp(myApp());
}

class myApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: homePageScreen(),
    );
  }
}

///
/// ***************
/// Todo App HomeScreen Code
/// **************

class homePageScreen extends StatefulWidget {
  @override
  State<homePageScreen> createState() => _homePageScreenState();
}

class _homePageScreenState extends State<homePageScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController desController = TextEditingController();
  final Box<TodoModel> todoBox = Hive.box("box");

  void addNotes() {
    if (titleController.text.isNotEmpty) {
      todoBox.add(
        TodoModel(title: titleController.text, description: desController.text),
      );
      titleController.clear();
      desController.clear();
      setState(() {});
    }
  }

  // delete fun
  void deleteTask(int index) {
    todoBox.deleteAt(index);
    setState(() {});
  }

  void addMyNotes() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add Notes"),
          content: Container(
           
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(hint: Text("Write a Notes")),
                ),

                TextField(
                  controller: desController,
                  decoration: InputDecoration(hint: Text("Short Description")),
                ),
              ],
            ),
          ),
          actions: [
            //cancel button
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7.0),
                ),
              ),
              child: Text("Cancel", style: TextStyle(color: Colors.white)),
            ),
            // add button
            ElevatedButton(
              onPressed: () {
                setState(() {
                    addNotes();  ;
                   Navigator.pop(context);
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7.0),
                ),
              ),
              child: Text("Add", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        onPressed: addMyNotes,
        child: Icon(Icons.add, color: Colors.white, size: 25),
      ),
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        title: Text("Todo Notes"),
      ),

      body: ListView.builder(
        itemCount: todoBox.length,
        itemBuilder: (context, index) {
          final todo = todoBox.getAt(index);
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              width: double.infinity,
              height: 90,
              decoration: BoxDecoration(
                border: Border.all(width: 1.5, color: Colors.black45),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          todo!.title,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        Text(
                          todo.description,
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => deleteTask(index),
                    icon: Icon(Icons.delete, color: Colors.red),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
