import 'package:flutter/material.dart';

class InfoButton extends StatelessWidget {
  final String text;
  final Null Function() onPressed;

  const InfoButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: text,
      child: IconButton(
        icon: const Icon(Icons.info_outline, color: Colors.grey),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(text),
              duration: const Duration(seconds: 2),
            ),
          );
        },
      ),
    );
  }
}
