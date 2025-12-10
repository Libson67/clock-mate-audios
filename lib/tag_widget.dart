import 'package:flutter/material.dart';

// Simple Tag Widget
class TagWidget extends StatelessWidget {
  final String label;
  final Color? color;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;
  final IconData? icon;

  const TagWidget({
    super.key,
    required this.label,
    this.color,
    this.onTap,
    this.onDelete,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final tagColor = color ?? Colors.blue;

    return ClipPath(
      clipper: TagClipper(),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.fromLTRB(
            28, // Left padding to account for the hole
            6,
            onDelete != null ? 8 : 20, // Right padding
            6,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: tagColor,
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 14, color: tagColor),
                const SizedBox(width: 4),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: tagColor,
                ),
              ),
              if (onDelete != null) ...[
                const SizedBox(width: 4),
                InkWell(
                  onTap: onDelete,
                  borderRadius: BorderRadius.circular(10),
                  child: Icon(
                    Icons.close,
                    size: 16,
                    color: tagColor,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// Custom Clipper for the Tag Shape
class TagClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final double cornerRadius = 16.0;
    final double holeRadius = 6.0;
    final double pointWidth = 30.0;

    // Outer path
    final outerPath = Path();
    outerPath.moveTo(0, cornerRadius);
    outerPath.arcToPoint(Offset(cornerRadius, 0),
        radius: const Radius.circular(cornerRadius));
    outerPath.lineTo(size.width - pointWidth, 0);
    outerPath.lineTo(size.width, size.height / 2);
    outerPath.lineTo(size.width - pointWidth, size.height);
    outerPath.lineTo(cornerRadius, size.height);
    outerPath.arcToPoint(Offset(0, size.height - cornerRadius),
        radius: const Radius.circular(cornerRadius));
    outerPath.close();

    // The hole
    final holePath = Path();
    holePath.addOval(Rect.fromCircle(
        center: Offset(cornerRadius, size.height / 2), radius: holeRadius));

    // Subtract the hole from the main path
    return Path.combine(PathOperation.difference, outerPath, holePath);
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}