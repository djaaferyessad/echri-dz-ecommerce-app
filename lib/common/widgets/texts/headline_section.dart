import 'package:flutter/material.dart';

class ESectionHeading extends StatelessWidget {
  const ESectionHeading({
    super.key,
    required this.text,
    this.showButton = true,
    this.btnTitle = "View all",
    this.textColor,
    this.onPressed,
  });
  final bool showButton;
  final String text;
  final String btnTitle;
  final Color? textColor;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          text,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall!.apply(color: textColor),
        ),
        if (showButton) TextButton(onPressed: onPressed, child: Text("button")),
      ],
    );
  }
}