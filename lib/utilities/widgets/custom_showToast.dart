import 'package:flutter/material.dart';



void showCustomToast({
  required BuildContext context,
  required String text,
  Color color = Colors.black87,
}) {
  final snackBar = SnackBar(
    backgroundColor: color,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    content: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white),
            softWrap: true,
          ),
        ),
        GestureDetector(
          onTap: () => ScaffoldMessenger.of(context).hideCurrentSnackBar(),
          child: const Padding(
            padding: EdgeInsets.only(left: 8.0),
            child: Icon(Icons.close, color: Colors.white, size: 20),
          ),
        ),
      ],
    ),
    duration: const Duration(seconds: 4),
  );

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(snackBar);
}
