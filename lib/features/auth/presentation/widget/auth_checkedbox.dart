import 'package:flutter/material.dart';

class CheckedBox extends StatefulWidget {
  final bool isChecked;
  const CheckedBox({super.key, this.isChecked = false});

  @override
  State<CheckedBox> createState() => _CheckedBoxState();
}

class _CheckedBoxState extends State<CheckedBox> {
  late bool _isChecked;

  @override
  void initState() {
    super.initState();
    _isChecked = widget.isChecked;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: _isChecked,
          onChanged: (bool? value) {
            setState(() {
              _isChecked = value ?? false;
            });
          },
        ),
        Expanded(
          child: Text(
            "I understand my confidentiality is protected.",
            style: TextStyle(fontSize: 14.0),
          ),
        ),
      ],
    );
  }
}
