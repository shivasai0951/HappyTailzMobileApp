import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import '../../Repo/login_service.dart';
import '../../constant/appText.dart';
import '../../utilities/FontSizeProvider.dart';
import '../../utilities/app_colors.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/widgets/custom_showToast.dart';
import '../../utilities/widgets/custom_textfield.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {


  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool _loading = false;

  Future<void> _signup() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _loading = true);
      if (_passwordController.text != _confirmPasswordController.text) {
        setState(() => _loading = false);

        showCustomToast(
          context: context,
          text: AppText().passwordsDoNotMatch,
          color: AppColors.red,
        );
        return;
      }

      try {
        final success = await LoginService.register(
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );

        if (success) {
          setState(() => _loading = false);

          showCustomToast(
            context: context,
            text: AppText().accountCreated,
            color: AppColors.green,
          );
          Navigator.pop(context); // Go back to login
        }
      } catch (e) {
        setState(() => _loading = false);

        showCustomToast(
          context: context,
          text: "Error: $e",
          color: AppColors.red,
        );
      }
    }
  }




  @override
  Widget build(BuildContext context) {

    double headerSize = Provider.of<FontSizeProvider>(context).headerSize;
    double subtextSize = Provider.of<FontSizeProvider>(context).subtextSize;

    return Scaffold(
      appBar: AppBar(backgroundColor: AppColors.white,),
      backgroundColor: AppColors.white,
      body: Column(
        children: [

          const SizedBox(height: 30),

          /// Expanded container takes all space till bottom
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                    topRight: Radius.circular(60.0),
                    topLeft: Radius.circular(60.0)),
                color: AppColors.orange,
              ),
              width: double.infinity,
              // color: Colors.blue[100],
              padding: const EdgeInsets.fromLTRB(30,20,30,0),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 15),
                       Text("Create an account",style: TextStyle(fontSize: headerSize,fontWeight: FontWeight.bold),),
                      const SizedBox(height: 15),

                      /// name field
                      CustomTextField(
                        controller: _nameController,
                        label: "Name",
                        prefixIcon: Icons.person,
                      ),
                      const SizedBox(height: 15),

                      /// Email field
                      CustomTextField(
                        controller: _emailController,
                        label: "Email",
                        prefixIcon: Icons.email,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Enter your email";
                          }
                          if (!value.contains("@")) {
                            return "Enter a valid email";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),


                      /// password field
                      CustomTextField(
                        controller: _passwordController,
                        label: "Password",
                        prefixIcon: Icons.lock_open,
                      ),
                      const SizedBox(height: 15),

                      ///confirm password
                      CustomTextField(
                        controller: _confirmPasswordController,
                        label: "Confirm Password",
                        prefixIcon: Icons.lock_open,
                      ),
                      const SizedBox(height: 15),

                      /// Login button
                      _loading
                          ? const SizedBox(
                        child: Center(
                            child: CircularProgressIndicator()
                        ),
                        height: 60.0,
                        width: 60.0,
                      )
                          : CustomButton(
                        text: "Signup",
                        onPressed: _signup,
                        color: AppColors.buttonColor,
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                           Text("already have an account? ",style: TextStyle(color: AppColors.black,fontSize: subtextSize)),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child:   Text("login",style: TextStyle(color: AppColors.white,fontSize:subtextSize ),),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
