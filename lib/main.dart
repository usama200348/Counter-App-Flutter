import 'package:flutter/material.dart';
import 'package:state_management/Widget/Counter.dart';

void main(){
runApp(const MyApp());
}


  //This is Stateless Widget Of Flutter
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ConunterApp(),
    );
  }
}

