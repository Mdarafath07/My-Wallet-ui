import 'package:flutter/material.dart';
import 'package:my_wallet/ui/screens/home_screen.dart';
import 'package:my_wallet/ui/screens/navigationbar.dart';

class Myapp extends StatefulWidget {
  const Myapp({super.key});

  @override
  State<Myapp> createState() => _MyappState();
}

class _MyappState extends State<Myapp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "My Walled",
      home: Navigationbar(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0Xff9B79F1),
      ),
    );
  }
}
