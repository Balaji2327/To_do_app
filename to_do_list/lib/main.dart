import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  String displayText = "No text entered";

  List<String> todoList = [];
  TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'poppins'),
      home: Scaffold(
        appBar: AppBar(
          leading: Icon(Icons.menu),
          backgroundColor: Colors.deepOrangeAccent,
          title: Text("Todo App", style: TextStyle(fontSize: 25)),
          centerTitle: false,
          leadingWidth: 50,
        ),
        backgroundColor: const Color.fromARGB(218, 255, 255, 255),
        body: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    child: TextField(
                      controller: textEditingController,
                      decoration: InputDecoration(
                        labelText: 'Enter text',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ),
                MaterialButton(
                  onPressed: () {
                    setState(() {
                      todoList.add(textEditingController.text);
                      textEditingController.clear();
                    });
                  },
                  height: 40,
                  color: const Color.fromRGBO(54, 69, 79, 1),
                  textColor: const Color.fromARGB(255, 255, 255, 255),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text("Add"),
                ),
              ],
            ),

            Flexible(
              child: ListView.builder(
                itemCount: todoList.length,
                itemBuilder: (context, index) {
                  return Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          child: Text(todoList[index]),
                        ),
                      ),
                      MaterialButton(
                        child: Icon(
                          Icons.delete,
                          color: Color.fromARGB(255, 203, 0, 0),
                        ),
                        onPressed: () {
                          setState(() {
                            todoList.removeAt(index);
                          });
                        },
                      ),
                    ],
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
