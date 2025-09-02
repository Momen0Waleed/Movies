import 'package:flutter/material.dart';

class RegisterButtonWidget extends StatelessWidget {
  const RegisterButtonWidget({
    super.key,
    required this.bgColor,
    required this.child,
    this.buttonAction,
  });
  final Widget child;
  final Color bgColor;
  final Function()? buttonAction;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: buttonAction,
      child: Container(
        width: double.infinity,
        height: 60,
        // padding: EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Align(alignment: Alignment.center, child: child),
      ),
    );
  }
}
