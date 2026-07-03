import 'package:flutter/material.dart';
import 'package:untitled10/Open_Library/OpenLibrary_page.dart';
import 'package:untitled10/Produsk/produsk_page.dart';
import 'package:untitled10/game/HomePage.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomePage2()
    );
  }
}


