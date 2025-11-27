import 'package:flutter/material.dart';

class AppFileScreen extends StatelessWidget {
  const AppFileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App File Screen'),
      ),
      body: const Center(
        child: Text('This is the App File Screen'),
      ),
    );
  }
}