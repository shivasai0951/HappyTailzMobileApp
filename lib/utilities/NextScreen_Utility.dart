import 'package:flutter/material.dart';

class NavigatorClass {
  /// Static method so you can call it without creating an object
  static void navigateToNextScreen(
      BuildContext context,
      Widget nextScreen, {
        Function? onReturn, // callback function when screen pops
      }) {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (context) => nextScreen))
        .then((value) {
      if (onReturn != null) {
        onReturn(); // call the function passed from params
      }
    });
  }


  static void navigateToFinalScreen(BuildContext context, Widget nextScreen) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => nextScreen),
    );
  }
}
