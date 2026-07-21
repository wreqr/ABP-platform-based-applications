import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const ModNetworking());
}

class ModNetworking extends StatefulWidget {
  const ModNetworking({Key? key}) : super(key: key);

  @override
  State<ModNetworking> createState() => _ModNetworkingState();
}

class _ModNetworkingState extends State<ModNetworking> {

  List data = [];

  String titlePage = "Networking 1";

  @override
  void initState() {
    super.initState();

    getData();
  }

  Future getData() async {

    var url = Uri.parse(
      "https://jsonplaceholder.typicode.com/posts"
    );

    var response = await http.get(url);

    setState(() {

      data = json.decode(response.body);

    });
  }

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      home: Scaffold(

        appBar: AppBar(
          title: Text(titlePage),
          backgroundColor: Colors.blue,
        ),

        body: ListView.builder(

          itemCount: data.length,

          itemBuilder: (context, index) {

            return Card(

              margin: const EdgeInsets.all(10),

              child: ListTile(

                title: Text(
                  data[index]["title"].toString(),
                ),

                subtitle: Text(
                  data[index]["body"].toString(),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}