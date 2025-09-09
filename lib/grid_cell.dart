import 'package:flutter/material.dart';

class GridCell extends StatelessWidget {
  final Color color;
  final VoidCallback? onTap;

  const GridCell({super.key, required this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade400, width: 1),
        ),
      ),
    );
  }
}
