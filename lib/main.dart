import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: _QuoteScreen(),
    );
  }
}

class _QuoteScreen extends StatefulWidget {
  State<_QuoteScreen> createState() => _QuoteScreenHome();
}

class _QuoteScreenHome extends State<_QuoteScreen> {
  @override
  void initState() {
    super.initState();
    fetchQuotes();
  }
  String currentQuote = "";
  String quoteAuthor = "";

 Future<void> fetchQuotes() async{
   final url = Uri.parse("https://zenquotes.io/api/random");

   try {
     final response = await http.get(url);

     if(response.statusCode == 200) {
       final data = jsonDecode(response.body);

       setState(() {
         currentQuote = data[0]['q'];
         quoteAuthor = data[0]['a'];
       });
     }
     else {
       setState(() {
         currentQuote = "Failed to load Quotes";
       });
     }
   }
   catch(e) {
     setState(() {
       print("Error ------ $e");
       currentQuote = "Internet Connection Failed";
     });
   }
 }

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Daily Quote by Ayan",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.amber,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
                decoration: BoxDecoration(color: Colors.amber),
                child: Center(
                  child: Text(
                    "Menu",
                    style: TextStyle(fontWeight: FontWeight.bold , fontSize: 35),
                  ),
                )
            ),

            ListTile(
              leading: Icon(Icons.home),
              title: Text(
                "Home",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            ListTile(
              leading: Icon(Icons.sunny),
              title: Text(
                "Theme",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            ListTile(
              leading: Icon(Icons.settings),
              title: Text(
                "Settings",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.amber,
              borderRadius: BorderRadius.all(Radius.circular(20)),
              border: Border.all(color: Colors.black),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                currentQuote.isEmpty
                    ? "Loading quote..."
                    : currentQuote,
                style: TextStyle(fontWeight: FontWeight.bold , fontSize: 20),
              ),
            ),
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: fetchQuotes,
        backgroundColor: Colors.amber,
        child: const Icon(
          Icons.refresh,
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          selectedItemColor: Colors.black,
          selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
          backgroundColor: Colors.amber,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.format_quote),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "Settings",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile",
            )
          ]
      ),
    );
  }
}



