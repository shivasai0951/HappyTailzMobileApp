import 'package:flutter/material.dart';
import '../../utilities/FontSizeProvider.dart';
import 'package:provider/provider.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;


  // 👇 New optional parameters
  final IconData? actionIcon;
  final VoidCallback? onActionPressed;

  const CustomAppbar({
    super.key,
    required this.title,
    required this.onPressed,
    this.backgroundColor = Colors.blue,
    this.textColor = Colors.white,
    this.actionIcon,
    this.onActionPressed,
  });

  @override
  Widget build(BuildContext context) {
    double headerSize = Provider.of<FontSizeProvider>(context).headerSize;
    return AppBar(
      backgroundColor: backgroundColor,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios),
        onPressed: onPressed,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: headerSize,
          color: textColor, // apply textColor
        ),
      ),
      /// 👇 Add optional action button (only if provided)
      actions: [
        if (actionIcon != null)
          IconButton(
            icon: Icon(actionIcon, color: textColor),
            onPressed: onActionPressed ?? () {}, // not mandatory
          ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
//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