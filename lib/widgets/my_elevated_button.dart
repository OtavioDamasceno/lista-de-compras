import 'package:flutter/material.dart';

class MyElevatedButton extends StatefulWidget {
  final Function() onPressed;
  final String titulo;

  const MyElevatedButton({
    super.key,
    required this.onPressed,
    required this.titulo,
  });

  @override
  State<MyElevatedButton> createState() => _MyElevatedButtonState();
}

class _MyElevatedButtonState extends State<MyElevatedButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
      onPressed: widget.onPressed,
      child: Text(widget.titulo, style: TextStyle(color: Colors.black)),
    );
  }
}
