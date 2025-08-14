import 'package:eTemplatePad/app/config/colors.config.dart';
import 'package:flutter/material.dart';

class CircularCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const CircularCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Container(
        width: 17,
        height: 17,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white, // Checked/unchecked state
          border: Border.all(
            color: value ? ColorsConfig.primary : Colors.grey,
            width: 1,
          ),
        ),
        child: value
            ? const Center(
          child: Icon(
            Icons.circle,
            color: ColorsConfig.primary,
            size: 13,
          ),
        )
            : null,
      ),
    );
  }
}