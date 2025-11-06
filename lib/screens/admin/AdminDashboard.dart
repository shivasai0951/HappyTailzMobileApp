import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:happy_tailz/screens/admin/AdminProfile.dart';
import 'package:happy_tailz/screens/admin/Admininfo.dart';
import 'package:happy_tailz/screens/admin/adminHome.dart';

import '../../Repo/login_service.dart';
import '../../utilities/NextScreen_Utility.dart';
import '../../utilities/app_colors.dart';
import '../MenuScreens/SettingsPage.dart';

import '../../utilities/FontSizeProvider.dart';
import '../../utilities/NextScreen_Utility.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/widgets/custom_textfield.dart';

import 'package:provider/provider.dart';

import '../CommonScreens/userProfileEdit.dart';
import '../MenuScreens/aboutUsScreen.dart';
import '../MenuScreens/changePassword.dart';
import '../auth/login.dart';
import 'AdminCreation.dart';

class Admindashboard extends StatefulWidget {
  const Admindashboard({super.key});

  @override
  State<Admindashboard> createState() => _AdmindashboardState();
}

class _AdmindashboardState extends State<Admindashboard> {
  int _selectedIndex = 0;
  final _loginService = LoginService();


  final List<Widget> _pages = const [
    AdminHome(),
    AdminCreation(),
    Admininfo(),
    AdminProfile(),
  ];


  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {

    double headerSize = Provider.of<FontSizeProvider>(context).headerSize;
    double subtextSize = Provider.of<FontSizeProvider>(context).subtextSize;

    return Scaffold(
      appBar: AppBar(backgroundColor: AppColors.white,
       // title: const Text("My App"),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {
              setState(() {
                _selectedIndex = 2;
              });
            },
          ),
        ],
      ),

      /// Drawer (Sidebar)
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color:AppColors.white),
              child: Image.asset('assets/images/icon.jpg',fit: BoxFit.fitHeight,)
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title:  Text("Font Setting",style: TextStyle(fontSize: subtextSize),),
              onTap: () {
                NavigatorClass.navigateToNextScreen(context, SettingsPage());
              },
            ),
            Divider(),
            ListTile(
              leading: const Icon(Icons.lock),
              title:  Text("Change password",style: TextStyle(fontSize: subtextSize),),
              onTap: () {
                NavigatorClass.navigateToNextScreen(context, ChangePasswordEdit());
              },
            ),
            Divider(),
            ListTile(
              leading: const Icon(Icons.policy),
              title:  Text("Privacy policy",style: TextStyle(fontSize: subtextSize),),
              onTap: () {
                Navigator.pop(context);
               // _onItemTapped(1);
              },
            ),

            Divider(),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title:  Text("About us",style: TextStyle(fontSize: subtextSize),),
              onTap: () {
                NavigatorClass.navigateToNextScreen(context, AboutUsScreen());
              },
            ),
            Divider(),
            ListTile(
              leading: const Icon(Icons.exit_to_app),
              title:  Text("logout",style: TextStyle(fontSize: subtextSize),),
              onTap: () {
                _loginService.logout(context);
              },
            ),
            Divider(),
            ListTile(
              leading: const Icon(Icons.download),
              title:  Text("App info",style: TextStyle(fontSize: subtextSize),),
              onTap: () {
                Navigator.pop(context);
               // _onItemTapped(2);
              },
            ),
            Divider(),
          ],
        ),
      ),

      /// Body changes with bottom nav
      body: _pages[_selectedIndex],

      /// Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        backgroundColor: AppColors.white,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            backgroundColor:AppColors.black,
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            backgroundColor:AppColors.black,
            icon: Icon(Icons.create_outlined),
            label: "Creation",
          ),
          BottomNavigationBarItem(
            backgroundColor:AppColors.black,
            icon: Icon(Icons.info),
            label: "Info",
          ),
          BottomNavigationBarItem(
            backgroundColor:AppColors.black,
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
