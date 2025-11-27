import 'package:flutter/material.dart';

class UiControlsScreen extends StatelessWidget {
  const UiControlsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('IU Controls Screen')),
      body: _UiControlsWidget(),
    );
  }
}

class _UiControlsWidget extends StatefulWidget {
  const _UiControlsWidget();

  @override
  State<_UiControlsWidget> createState() => _UiControlsWidgetState();
}

enum MenuOptions { option1, option2, option3 }

class _UiControlsWidgetState extends State<_UiControlsWidget> {
  bool isActive = true;
  MenuOptions selectedOption = MenuOptions.option1;
  bool wantsWater = false;
  bool wantsCoke = false;
  bool wantsJuice = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const ClampingScrollPhysics(),
      children: [
        SwitchListTile(
          title: const Text('UI Controls'),
          subtitle: const Text('Various UI controls examples'),
          value: isActive,
          onChanged: (value) => setState(() {
            isActive = !isActive;
          }),
        ),
        ExpansionTile(
          title: const Text('Options'),
          subtitle: Text('$selectedOption selected'),
          children: [
            RadioListTile(
              title: const Text('Option 1'),
              subtitle: const Text('This is the first option'),
              value: MenuOptions.option1,
              groupValue: selectedOption,
              onChanged: (value) => setState(() {
                selectedOption = MenuOptions.option1;
              }),
            ),
            RadioListTile(
              title: const Text('Option 2'),
              subtitle: const Text('This is the second option'),
              value: MenuOptions.option2,
              groupValue: selectedOption,
              onChanged: (value) => setState(() {
                selectedOption = MenuOptions.option2;
              }),
            ),
            RadioListTile(
              title: const Text('Option 3'),
              subtitle: const Text('This is the third option'),
              value: MenuOptions.option3,
              groupValue: selectedOption,
              onChanged: (value) => setState(() {
                selectedOption = MenuOptions.option3;
              }),
            ),
          ],
        ),
        CheckboxListTile(
          title: const Text('Wanna drink water?'),
          value: wantsWater,
          onChanged: (value) => setState(() {
            wantsWater = !wantsWater;
          }),
          secondary: const Icon(Icons.local_drink),
        ),
        CheckboxListTile(
          title: const Text('Wanna drink coke?'),
          value: wantsCoke,
          onChanged: (value) => setState(() {
            wantsCoke = !wantsCoke;
          }),
          secondary: const Icon(Icons.local_cafe),
        ),
        CheckboxListTile(
          title: const Text('Wanna drink juice?'),
          value: wantsJuice,
          onChanged: (value) => setState(() {
            wantsJuice = !wantsJuice;
          }),
          secondary: const Icon(Icons.local_bar),
        ),
      ],
    );
  }
}
