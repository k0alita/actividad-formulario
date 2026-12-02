import 'package:flutter/material.dart';

class CheckWidget extends StatefulWidget {
  final String texto;
  final ValueChanged<bool>? onChanged;

  const CheckWidget({
    super.key,
    required this.texto,
    this.onChanged,
  });

  @override
  State<CheckWidget> createState() => _CheckWidgetState();
}

class _CheckWidgetState extends State<CheckWidget> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: _isChecked,
      title: Text(widget.texto, style: const TextStyle(fontSize: 16)),
      activeColor: Colors.blue.shade500,
      onChanged: (bool? newValue) {
        setState(() {
          _isChecked = newValue ?? false;
        });
        if (widget.onChanged != null) {
          widget.onChanged!(_isChecked);
        }
      },
    );
  }
}
