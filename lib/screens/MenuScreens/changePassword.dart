import 'package:flutter/material.dart';
import 'package:happy_tailz/constant/appText.dart';
import 'package:happy_tailz/utilities/app_colors.dart';

import '../../constant/ConstantUrl.dart';
import '../../utilities/widgets/custom_appbar.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/widgets/custom_showToast.dart';
import '../../utilities/widgets/custom_textfield.dart';
import 'package:provider/provider.dart';
import '../../utilities/FontSizeProvider.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';


class ChangePasswordEdit extends StatefulWidget {
  @override
  _ChangePasswordEditState createState() => _ChangePasswordEditState();
}

class _ChangePasswordEditState extends State<ChangePasswordEdit> {
  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _ConfirmPasswordController = TextEditingController();

  bool _loading = false;

  @override
  Widget build(BuildContext context) {

    double headerSize = Provider.of<FontSizeProvider>(context).headerSize;
    double subtextSize = Provider.of<FontSizeProvider>(context).subtextSize;

    return Scaffold(
      backgroundColor: AppColors.white,
      //  appBar: AppBar(title: Text("Profile",style: TextStyle(fontSize: headerSize),),backgroundColor: AppColors.white,),
      appBar: CustomAppbar(
        title: AppText().changePassword,
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(
              controller: oldPasswordController,
              label: AppText().oldPassword,
              prefixIcon: Icons.lock_rounded,
            ),
            SizedBox(height: 12),
            CustomTextField(
              controller: _newPasswordController,
              label: AppText().newPassword,
              prefixIcon: Icons.lock_rounded,
            ),
            SizedBox(height: 12),

            CustomTextField(
              controller: _ConfirmPasswordController,
              label: AppText().confirmPassword,
              prefixIcon: Icons.lock_rounded,
            ),

            SizedBox(height: 20),
            _loading
                ? const SizedBox(
              child: Center(
                  child: CircularProgressIndicator()
              ),
              height: 60.0,
              width: 60.0,
            )
                : CustomButton(
              text: AppText().changePassword,
              onPressed: _submitForm,
              color: AppColors.buttonColor,
            ),
          ],
        ),
      ),
    );
  }


  Future<void> _submitForm() async {
    setState(() => _loading = true);
    final oldPassword = oldPasswordController.text.trim();
    final newPassword = _newPasswordController.text.trim();
    final confirmPassword = _ConfirmPasswordController.text.trim();

    // ✅ Validation
    if (newPassword != confirmPassword) {
      setState(() => _loading = false);

      showCustomToast(
        context: context,
        text: AppText().newPasswordAndConfirmPasswordMustMatch,
        color: AppColors.red,
      );
      return;
    }

    try {
      final token = Hive.box('authBox').get('token');

      final response = await http.put(
        Uri.parse(ConstantUrl().passwordChange),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({
          "oldPassword": oldPassword,
          "newPassword": newPassword,
        }),
      );

      print("➡️ Status: ${response.statusCode}");
      print("➡️ Response Body: ${response.body}");

      if (response.statusCode == 200) {
        setState(() => _loading = false);

        showCustomToast(
          context: context,
          text: AppText().passwordChangedSuccessfully,
          color: AppColors.green,
        );
        Navigator.pop(context); // ✅ close screen on success
      } else {
        setState(() => _loading = false);
        final msg = response.body.isNotEmpty ? response.body : "Something went wrong";

        showCustomToast(
          context: context,
          text: "Error: $msg",
          color: AppColors.red,
        );
      }
    } catch (e) {
      setState(() => _loading = false);
      showCustomToast(
        context: context,
        text: "⚠️ Exception: $e",
        color: AppColors.red,
      );

    }
  }

}
