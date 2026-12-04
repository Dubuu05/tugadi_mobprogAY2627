import 'package:flutter/material.dart';
import '../constants.dart';

class CustomButton extends StatelessWidget {
  final String buttonName;
  final VoidCallback onPressed;
  final String buttonType;

  const CustomButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.buttonType = 'filled',
  });

  @override
  Widget build(BuildContext context) {
    final outlined = buttonType == 'outlined';

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: outlined ? Colors.white : fbPrimary,
        foregroundColor: outlined ? fbPrimary : Colors.white,
        side: BorderSide(color: fbPrimary),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
      ),
      child: Text(buttonName),
    );
  }
}
