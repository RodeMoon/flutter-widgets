import 'package:flutter/material.dart';

class SnackbarScreen extends StatelessWidget {
  const SnackbarScreen({super.key});

  void showCustomSnackbar(BuildContext context) {
    ScaffoldMessenger.of(context).clearSnackBars();
    final snackBar = SnackBar(
      content: const Text('This is a custom Snackbar!'),
      action: SnackBarAction(label: 'Undo', onPressed: () {}),
      duration: const Duration(seconds: 2),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  void openDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text('Dialog Title'),
          content: const Text('This is a sample dialog content.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Snackbar Screen')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showCustomSnackbar(context);
        },
        icon: const Icon(Icons.remove_red_eye_outlined),
        label: const Text('Show Snackbar'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Press the button to show a Snackbar'),
            FilledButton(onPressed: () {
              showAboutDialog(context: context,
              children: [
                const Text('This is a sample Flutter application demonstrating Snackbar usage.')
              ]);
            }, child: const Text('License')),
            FilledButton(onPressed: () {
              openDialog(context);
            }, child: const Text('Show dialog')),
          ],
        ),
      ),
    );
  }
}
