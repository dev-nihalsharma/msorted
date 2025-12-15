import 'package:flutter/material.dart';

class SmallDot extends StatelessWidget {
  const SmallDot({super.key, this.size = 8, this.margin = 8, this.color = Colors.grey});

  final double size;
  final double margin;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      margin: EdgeInsets.all(margin),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(50),
      ),
    );
  }
}
