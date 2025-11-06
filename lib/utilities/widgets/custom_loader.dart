import 'package:flutter/material.dart';
import '../app_colors.dart';

class GifLoader extends StatelessWidget {
  final double size;
  final String assetPath;

  const GifLoader({
    Key? key,
    this.size = 100,
    this.assetPath = 'assets/images/loader.gif',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body:Center(
        child: Image.asset(
          assetPath,
          width: size,
          height: size,
          fit: BoxFit.contain,
        ),
      )
    );
  }
}

class NoInternetLoader extends StatelessWidget {
  final double size;
  final String assetPath;

  const NoInternetLoader({
    Key? key,
    this.size = 150,
    this.assetPath = 'assets/images/noInternet.gif',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:Center(
          child: Image.asset(
            assetPath,
            width: size,
            height: size,
            fit: BoxFit.contain,
          ),
        )
    );
  }
}

class ErrorLoader extends StatelessWidget {
  final double size;
  final String assetPath;

  const ErrorLoader({
    Key? key,
    this.size = 200,
    this.assetPath = 'assets/images/Error.gif',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:Center(
          child: Image.asset(
            assetPath,
            width: size,
            height: size,
            fit: BoxFit.contain,
          ),
        )
    );
  }
}