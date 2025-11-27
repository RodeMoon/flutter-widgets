import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Progress Indicators')),
      body: const _ProgressView());
  }
}

class _ProgressView extends StatelessWidget {
  const _ProgressView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Text('Circular Progress Indicator'),
          SizedBox(height: 20),
          CircularProgressIndicator(strokeWidth: 2),
          SizedBox(height: 40),
          Text('Linear Progress Indicator'),
          SizedBox(height: 20),
          LinearProgressIndicator(),
          SizedBox(height: 40),
          Text('Control progress indicator value'),
          SizedBox(height: 20),
          _ControlledProgress(),
        ],
      ),
      
    );
  }
}

class _ControlledProgress extends StatelessWidget {
  const _ControlledProgress();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<double>(
      stream: Stream.periodic(Duration(milliseconds: 300), (value) {
        return (value * 2) / 100;
      }).takeWhile((value) => value <= 1),
      builder: (context, snapshot) {
        final progress = snapshot.data ?? 0.0;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              CircularProgressIndicator(
                value: progress,
                strokeWidth: 6,
                backgroundColor: Colors.black26,
              ),
              SizedBox(width: 20),
              Expanded(
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.black26,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}