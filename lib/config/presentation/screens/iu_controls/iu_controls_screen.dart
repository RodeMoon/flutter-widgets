import 'package:flutter/material.dart';

class IuControlsScreen extends StatelessWidget {
  const IuControlsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('IU Controls Screen'),
      ),
      body: const Center(
        child: Text('This is the IU Controls Screen'),
      ),
    );
  }
}