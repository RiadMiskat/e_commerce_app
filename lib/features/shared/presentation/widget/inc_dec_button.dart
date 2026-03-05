import 'package:e_commerce/app/app_colors.dart';
import 'package:flutter/material.dart';

class IncDecButton extends StatefulWidget {
  const IncDecButton({super.key, required this.onChange});
  final Function(int) onChange;

  @override
  State<IncDecButton> createState() => _IncDecButtonState();
}

class _IncDecButtonState extends State<IncDecButton> {
  int _currentValue = 1;
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 4,
      children: [
        buildButton(Icons.remove, () {
          if (_currentValue > 1) {
            setState(() {
              _currentValue--;
              widget.onChange(_currentValue);
            });
          }
        }),
        Text(
          _currentValue.toString(),
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        buildButton(Icons.add, () {
          setState(() {
            _currentValue++;
            widget.onChange(_currentValue);
          });
        }),
      ],
    );
  }

  Widget buildButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.themeColor,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Padding(
          padding: const EdgeInsets.all(2.0),
          child: Icon(icon, color: Colors.white, size: 18),
        ),
      ),
    );
  }
}
