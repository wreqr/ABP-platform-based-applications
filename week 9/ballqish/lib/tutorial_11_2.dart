import 'package:flutter/material.dart';

class MyApp11_2 extends StatefulWidget {
  const MyApp11_2({super.key});

  @override
  State<MyApp11_2> createState() => _MyApp11_2State();
}

class _MyApp11_2State extends State<MyApp11_2> {

  List<Map<String, dynamic>> data = [
    {
      "title": "Native App",
      "platform": "Android, iOS",
      "lang": "Java, Kotlin, Swift",
      "color": Colors.red,
    },
    {
      "title": "Hybrid App",
      "platform": "Android, iOS, Web",
      "lang": "Dart, Javascript",
      "color": Colors.green,
    },
  ];

  TextEditingController titleController = TextEditingController();
  TextEditingController platformController = TextEditingController();
  TextEditingController langController = TextEditingController();

  Color selectedColor = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Tutorial 11-2"),
        backgroundColor: Colors.blue,
      ),

      body: ListView.builder(
        itemCount: data.length,

        itemBuilder: (context, index) {

          return Card(
            margin: const EdgeInsets.all(10),

            child: ListTile(

              leading: CircleAvatar(
                backgroundColor: data[index]['color'],
              ),

              title: Text(data[index]['title']),

              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(data[index]['platform']),

                  Text(data[index]['lang']),
                ],
              ),

              onTap: () {

                showDialog(
                  context: context,

                  builder: (context) {

                    return AlertDialog(

                      title: Text(data[index]['title']),

                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [

                          Text(
                            "Platform : ${data[index]['platform']}",
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "Language : ${data[index]['lang']}",
                          ),
                        ],
                      ),

                      actions: [

                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          child: const Text("Close"),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(

        child: const Icon(Icons.add),

        onPressed: () {

          showDialog(
            context: context,

            builder: (context) {

              return AlertDialog(

                title: const Text("Add New Tech"),

                content: SingleChildScrollView(

                  child: Column(
                    mainAxisSize: MainAxisSize.min,

                    children: [

                      TextField(
                        controller: titleController,

                        decoration: const InputDecoration(
                          labelText: "Tech Name",
                        ),
                      ),

                      TextField(
                        controller: platformController,

                        decoration: const InputDecoration(
                          labelText: "Platform",
                        ),
                      ),

                      TextField(
                        controller: langController,

                        decoration: const InputDecoration(
                          labelText: "Language",
                        ),
                      ),

                      const SizedBox(height: 15),

                      DropdownButtonFormField<Color>(

                        value: selectedColor,

                        items: [
                          DropdownMenuItem(
                            value: Colors.red,
                            child: const Text("Red"),
                          ),

                          DropdownMenuItem(
                            value: Colors.green,
                            child: const Text("Green"),
                          ),

                          DropdownMenuItem(
                            value: Colors.blue,
                            child: const Text("Blue"),
                          ),
                        ],

                        onChanged: (value) {

                          setState(() {
                            selectedColor = value!;
                          });
                        },
                      ),
                    ],
                  ),
                ),

                actions: [

                  TextButton(

                    onPressed: () {

                      setState(() {

                        data.add({

                          "title": titleController.text,
                          "platform": platformController.text,
                          "lang": langController.text,
                          "color": selectedColor,
                        });
                      });

                      titleController.clear();
                      platformController.clear();
                      langController.clear();

                      Navigator.pop(context);
                    },

                    child: const Text("Save"),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}