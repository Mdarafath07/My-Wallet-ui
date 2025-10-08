import 'package:flutter/material.dart';

class MoreScreens extends StatefulWidget {
  const MoreScreens({super.key});

  @override
  State<MoreScreens> createState() => _MoreScreensState();
}

class _MoreScreensState extends State<MoreScreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("More Screen")));
  }
}
