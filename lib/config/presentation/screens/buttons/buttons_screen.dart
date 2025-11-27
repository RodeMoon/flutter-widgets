import 'package:flutter/material.dart';

class ButtonsScreen extends StatelessWidget {
  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buttons Screen')),
      body: const _ButtonsView(),
    );
  }
}

class _ButtonsView extends StatelessWidget {
  const _ButtonsView();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        ElevatedButton(onPressed: () {}, child: const Text('Elevated Button')),
        const SizedBox(width: 10),
        ElevatedButton(onPressed: null, child: const Text('Elevated Disabled')),
        const SizedBox(width: 10),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.access_alarm),
          label: const Text('Elevated Icon'),
        ),
        FilledButton(onPressed: (){}, child: const Text('Filled Button')),
        const SizedBox(width: 10),
        FilledButton.icon(
          onPressed: (){},
          icon: const Icon(Icons.account_box),
          label: const Text('Filled Icon'),
        ),
        OutlinedButton(onPressed: (){}, child: const Text('Outlined Button')),
        const SizedBox(width: 10),
        OutlinedButton.icon(
          onPressed: (){},
          icon: const Icon(Icons.ad_units),
          label: const Text('Outlined Icon'),
        ),
        TextButton(onPressed: (){}, child: Text('Text')),
        const SizedBox(width: 10),
        TextButton.icon(
          onPressed: (){},
          icon: const Icon(Icons.text_fields),
          label: const Text('Text Icon'),
        ),
        IconButton (
          onPressed: (){},
          icon: const Icon(Icons.thumb_up),
        ),
        IconButton (
          onPressed: null,
          icon: const Icon(Icons.thumb_down),
        ),
        IconButton (
          onPressed: (){},
          icon: const Icon(Icons.volume_up),
          style: IconButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
        ),
      ],
    );
  }
}
