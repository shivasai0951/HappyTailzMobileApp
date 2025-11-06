import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import 'package:flutter/material.dart';
import 'package:happy_tailz/screens/admin/AdminDashboard.dart';
import '../constant/ConstantUrl.dart';
import '../constant/appText.dart';
import '../screens/auth/login.dart';
import '../screens/user/UserDashboard.dart';
import '../utilities/NextScreen_Utility.dart';
import '../utilities/app_colors.dart';
import '../utilities/widgets/custom_showToast.dart';


class LoginService {
  ConstantUrl constantUrl =new ConstantUrl();

  Future<void> login(BuildContext context, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse(constantUrl.login),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );


      print("${response.request!.url}");
      print("${response.statusCode}");
      print("${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // store in hive
        var box = Hive.box('authBox');
        box.put('token', data['token']);
        box.put('userId', data['user']['id']);
        box.put('name', data['user']['name']);
        box.put('email', data['user']['email']);
        box.put('role', data['user']['role']);

        // navigate based on role
        if (data['user']['role'] == "admin") {
          NavigatorClass.navigateToFinalScreen(context,  Admindashboard());
        } else {
          NavigatorClass.navigateToFinalScreen(context, const UserDashboard());
        }
      } else {


        showCustomToast(
          context: context,
          text: AppText().invalidCredentials,
          color:AppColors.red,
        );
      }
    } catch (e) {

      showCustomToast(
        context: context,
        text: "Error: $e",
        color: AppColors.red,
      );
    }
  }

  String? getToken() {
    return Hive.box('authBox').get('token');
  }

  String? getRole() {
    return Hive.box('authBox').get('role');
  }

  Future<void> logout(BuildContext context) async {
    var box = Hive.box('authBox');
    await box.clear();

    NavigatorClass.navigateToFinalScreen(context, const LoginScreen());
  }


  static Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ConstantUrl().register),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "email": email,
          "password": password,
          "role": "user" // default role
        }),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return true;
      } else {
        throw Exception("Failed → ${response.statusCode}: ${response.body}");
      }
    } catch (e) {
      rethrow;
    }
  }
}
