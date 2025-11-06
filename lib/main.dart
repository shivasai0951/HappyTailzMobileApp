import 'dart:async';
import 'package:flutter/material.dart';
import 'package:happy_tailz/screens/admin/AdminDashboard.dart';
import 'package:happy_tailz/screens/auth/login.dart';
import 'package:happy_tailz/screens/user/UserDashboard.dart';
import 'package:happy_tailz/utilities/FontSizeProvider.dart';
import 'package:happy_tailz/utilities/NextScreen_Utility.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

import 'constant/ConstantUrl.dart';

  void main() async {
    await Hive.initFlutter();
    await Hive.openBox('settings');
    await Hive.openBox('loginDetails');
    await Hive.openBox('authBox');
    runApp(
        ChangeNotifierProvider(
            create: (_) => FontSizeProvider(),
            child: MyApp(),
        ),
        );

}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      title: 'Splash Screen',
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      home: Splash_Screen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Splash_Screen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}
class _SplashScreenState extends State<Splash_Screen> {
  bool _isCheckingServer = true;

  @override
  void initState() {
    super.initState();
    _checkServerAndNavigate();
  }

  Future<void> _checkServerAndNavigate() async {
    try {

      final response = await http
          .get(Uri.parse(ConstantUrl().healthCheck))
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        setState(() {
          _isCheckingServer = false;
        });

        // Wait 3 seconds before navigation (like original)
        Timer(const Duration(seconds: 2), () {
          final box = Hive.box('authBox');
          final token = box.get('token');
          final role = box.get('role');

          if (token != null && role != null) {
            if (role == "admin") {
              NavigatorClass.navigateToFinalScreen(
                  context, const Admindashboard());
            } else {
              NavigatorClass.navigateToFinalScreen(
                  context, const UserDashboard());
            }
          } else {
            NavigatorClass.navigateToFinalScreen(
                context, const LoginScreen());
          }
        });
      } else {
        _showErrorAndRetry();
      }
    } on TimeoutException {
      _showErrorAndRetry(message: "Server timeout. Please try again.");
    } catch (e) {
      _showErrorAndRetry(message: "Error connecting to server: $e");
    }
  }

  void _showErrorAndRetry({String? message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text("Server Error"),
        content: Text(message ?? "Failed to reach server."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _checkServerAndNavigate(); // retry
            },
            child: const Text("Retry"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        color: Colors.white,
        child:Image.asset('assets/images/icon.jpg')
    );
  }
}


