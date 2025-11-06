import 'package:flutter/material.dart';
import 'package:happy_tailz/screens/auth/register.dart';
import 'package:happy_tailz/utilities/app_colors.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../Repo/login_service.dart';
import '../../constant/appText.dart';
import '../../utilities/FontSizeProvider.dart';
import '../../utilities/NextScreen_Utility.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/widgets/custom_textfield.dart';

import 'package:provider/provider.dart';

import '../user/UserDashboard.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _loading = false;
  final _loginService = LoginService();

  void _handleLogin() async {
    setState(() => _loading = true);

    await _loginService.login(
      context,
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );
    setState(() => _loading = false);
  }


  var box = Hive.box('loginDetails');
  @override
  void initState() {
    setLoginDetails();
    // TODO: implement initState
    super.initState();
  }
  final _formKey = GlobalKey<FormState>();
  bool _rememberMe = false;

void storeLoginDetails(userName,password){
  box.clear();
 setState(() {
   box.put('userName', '$userName');
   box.put('password', '$password');
 });
}


void setLoginDetails(){
  print(box.get('userName'));
  print(box.get('password'));
  _emailController.text=box.get('userName')??"";
  _passwordController.text=box.get('password')??"";
  if( _emailController.text.isNotEmpty||_passwordController.text.isNotEmpty){
    _rememberMe=true;
  }
}

void _login() {
    if (_formKey.currentState!.validate()) {
      String email = _emailController.text.trim();
      String password = _passwordController.text.trim();
      _handleLogin();
      storeLoginDetails(email,password);
    }
  }

  @override
  Widget build(BuildContext context) {

    double headerSize = Provider.of<FontSizeProvider>(context).headerSize;
    double subtextSize = Provider.of<FontSizeProvider>(context).subtextSize;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        actions: [
        Padding(padding: EdgeInsets.all(15),child: Text(AppText().version,style: TextStyle(fontSize: subtextSize),)),
        ],
      ),
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          /// Logo from assets
          Image.asset(
            AppText().appIcon,
            height: 150,
          ),
          const SizedBox(height: 20),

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
                      const SizedBox(height: 25),
                       Text(AppText().login,style: TextStyle(fontSize: headerSize,fontWeight: FontWeight.bold),),
                      const SizedBox(height: 20),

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
                      const SizedBox(height: 16),

                      /// Password field (no lock icon)
                      CustomTextField(
                        controller: _passwordController,
                        label: AppText().password,
                        prefixIcon: Icons.abc, // ignored if you hide it
                        isPassword: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppText().enterYourPassword;
                          }
                          if (value.length < 6) {
                            return AppText().passwordMustBeAtLeastSixCharacters;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 5),

                      /// Remember me checkbox
                      Row(
                        children: [
                          Checkbox(
                            activeColor: AppColors.buttonColor,
                            checkColor: AppColors.white,
                            value: _rememberMe,
                            onChanged: (value) {
                              setState(() {
                                _rememberMe = value ?? false;
                              });
                            },
                          ),
                           Text(AppText().rememberMe,style: TextStyle(fontSize: subtextSize),)
                        ],
                      ),
                      const SizedBox(height: 20),

                      /// Login button
                      _loading
                          ?  const SizedBox(
                        height: 60.0,
                        width: 60.0,
                        child: Center(
                            child: CircularProgressIndicator(color: AppColors.buttonColor,)
                        ),
                      )
                          :  CustomButton(
                        text: AppText().login,
                        onPressed: _login,
                        color: AppColors.buttonColor,
                      ),

                      const SizedBox(height: 10),
                      Row(
                        children: [
                            Text(AppText().donotHaveAnAccount,style: TextStyle(color: AppColors.black,fontSize: subtextSize),),
                          TextButton(
                            onPressed: () {
                              NavigatorClass.navigateToNextScreen(context,  SignUpScreen());
                            },
                            child: Text(AppText().signUp,style: TextStyle(color: AppColors.white,fontSize: subtextSize),)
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
