import 'package:flutter/material.dart';

class InfiniteScrollScreen extends StatelessWidget {
  const InfiniteScrollScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Infinite Scroll Screen'),
      ),
      body: const Center(
        child: Text('This is the Infinite Scroll Screen'),
      ),
    );
  }
}