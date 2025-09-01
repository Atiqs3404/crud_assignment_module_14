import 'package:crud_app/screens/home_screen.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(CrudApp());
}

class CrudApp extends StatelessWidget {
  const CrudApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Crud_App",
      home: HomeScreenCrudApp(),
      theme: ThemeData(
        colorSchemeSeed: Colors.orange
      ),
    );
  }
}
