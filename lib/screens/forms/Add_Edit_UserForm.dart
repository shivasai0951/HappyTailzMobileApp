import 'package:flutter/material.dart';
import 'package:happy_tailz/constant/appText.dart';
import 'package:happy_tailz/utilities/app_colors.dart';

import '../../utilities/widgets/custom_appbar.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/widgets/custom_textfield.dart';
import 'package:provider/provider.dart';
import '../../utilities/FontSizeProvider.dart';

class UserFormScreen extends StatefulWidget {
  @override
  _UserFormScreenState createState() => _UserFormScreenState();
}

class _UserFormScreenState extends State<UserFormScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  void _submitForm() {
    // Collect form data
    final UserData = {
      "name": _nameController.text,
      "contact": _contactController.text,
      "email": _emailController.text,
      "address": _addressController.text,
    };

    print(UserData); // Replace with API call or DB save
  }

  @override
  Widget build(BuildContext context) {

    double headerSize = Provider.of<FontSizeProvider>(context).headerSize;
    double subtextSize = Provider.of<FontSizeProvider>(context).subtextSize;

    return Scaffold(
      backgroundColor: AppColors.white,
     // appBar: AppBar(title: Text("Users Creation",style: TextStyle(fontSize: headerSize),),backgroundColor: AppColors.white,),
      appBar: CustomAppbar(
        title: AppText().usersCreation,
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(
              controller: _nameController,
              label: "Name",
              prefixIcon: Icons.person,
            ),
            SizedBox(height: 12),
            CustomTextField(
              controller: _contactController,
              label: "Contact",
              prefixIcon: Icons.phone,
            ),
            SizedBox(height: 12),
            CustomTextField(
              controller: _emailController,
              label: "Email ID",
              prefixIcon: Icons.email,
            ),
            SizedBox(height: 12),
            CustomTextField(
              controller: _addressController,
              label: "Address",
              prefixIcon: Icons.location_on,
            ),

            SizedBox(height: 20),
            CustomButton(
              text: AppText().createUser,
              onPressed: _submitForm,
              color: AppColors.buttonColor,
            ),
          ],
        ),
      ),
    );
  }
}
