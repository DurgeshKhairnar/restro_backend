import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';

// ignore: must_be_immutable
class ElevatorButton extends StatefulWidget {
  bool isLoading;
  final String text;
   ElevatorButton({
    required this.onPressed,
    required this.text,
    this.isLoading = false,
    super.key,
  });

  final Future<void> Function()? onPressed;
  @override
  State<ElevatorButton> createState() => _ElevatorButton();
}

class _ElevatorButton extends State<ElevatorButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: widget.onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.orange,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.orange.withValues(alpha: 0.6),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           (widget.isLoading) ? Text(
              'Loading...',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ): Text(
              widget.text,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 9),
            Icon(Icons.arrow_forward_rounded, size: 20),
          ],
        ),
      ),
    );
  }
}
