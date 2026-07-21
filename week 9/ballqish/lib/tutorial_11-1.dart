import 'package:flutter/material.dart';
import 'main.dart';
import 'tutorial_11_2.dart'; // import page tutorial_11_2

class MyApp11_1 extends StatelessWidget {
  const MyApp11_1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ABP Minggu 11',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyTutorialPage(title: 'ABP Minggu 11'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyTutorialPage extends StatefulWidget {
  const MyTutorialPage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  _MyTutorialPageState createState() => _MyTutorialPageState();
}

class _MyTutorialPageState extends State<MyTutorialPage> {
  int selected = 0;
  PageController pc = PageController(initialPage: 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: PageView(
          controller: pc,
          onPageChanged: (index) {
            setState(() {
              selected = index;
            });
          },

          children: [

            // HOME PAGE
            Center(
              child: InkWell(
                child: const Text(
                  'Go to Home page',
                  style: TextStyle(fontSize: 30),
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MyApp(),
                    ),
                  );
                },
              ),
            ),

            // EMAIL PAGE DIGANTI DENGAN tutorial_11_2.dart
            MyApp11_2(),

            // PROFILE PAGE
            const Center(
              child: Text(
                'Profile page',
                style: TextStyle(fontSize: 30),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,

        backgroundColor: Colors.blue,

        selectedItemColor: Colors.deepOrange,

        unselectedItemColor: Colors.white,

        currentIndex: selected,

        onTap: (index) {
          setState(() {
            selected = index;
          });

          pc.animateToPage(
            index,
            duration: const Duration(milliseconds: 200),
            curve: Curves.linear,
          );
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.email),
            label: 'Email',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}