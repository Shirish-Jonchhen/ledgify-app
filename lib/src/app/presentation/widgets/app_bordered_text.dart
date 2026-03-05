import 'package:flutter/material.dart';

class AppBorderedText extends StatelessWidget {
  final String text;
  final TextStyle style;

  final Color borderColor;
  final double borderWidth;

  final TextAlign textAlign;
  final int? maxLines;
  final TextOverflow overflow;

  const AppBorderedText({
    super.key,
    required this.text,
    required this.style,
    this.borderColor = Colors.black,
    this.borderWidth = 2,
    this.textAlign = TextAlign.start,
    this.maxLines,
    this.overflow = TextOverflow.clip,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.centerLeft,
      children: [
        /// Border (Stroke)
        Text(
          text,
          maxLines: maxLines,
          overflow: overflow,
          textAlign: textAlign,
          style: style.copyWith(
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = borderWidth
              ..color = borderColor,
          ),
        ),

        /// Fill (Original style untouched)
        Text(
          text,
          maxLines: maxLines,
          overflow: overflow,
          textAlign: textAlign,
          style: style,
        ),
      ],
    );
  }
}
