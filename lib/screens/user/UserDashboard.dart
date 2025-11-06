import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:happy_tailz/screens/admin/AdminProfile.dart';
import '../../utilities/NextScreen_Utility.dart';
import '../../utilities/app_colors.dart';
import '../../utilities/widgets/custom_appInfo_Popup.dart';
import '../MenuScreens/SettingsPage.dart';
import 'package:hive/hive.dart';
import '../../utilities/FontSizeProvider.dart';
import 'package:provider/provider.dart';
import '../CommonScreens/petsList.dart';
import 'walkingRequestList.dart';
import '../MenuScreens/aboutUsScreen.dart';
import '../MenuScreens/changePassword.dart';
import '../auth/login.dart';
import 'DashboardHome.dart';



class UserDashboard extends StatefulWidget {
  const UserDashboard({super.key});

  @override
  State<UserDashboard> createState() => _UserDashboardState();
}

class _UserDashboardState extends State<UserDashboard> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const UserHome(),
    const WalkingRequestList(),
    const AdminProfile(),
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
    backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(110),
        child: AppBar(
          automaticallyImplyLeading: false,
          elevation: 2,
          backgroundColor: Colors.transparent,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.orange,
                  AppColors.buttonColor,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(50),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  offset: Offset(0, 6),
                  blurRadius: 12,
                ),
              ],
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // 👈 Left: Menu Icon
                    Builder(
                      builder: (context) => IconButton(
                        icon: const Icon(Icons.menu_rounded,
                            color: Colors.white, size: 30),
                        onPressed: () {
                          Scaffold.of(context).openDrawer();
                        },
                      ),
                    ),

                    // 👇 Center: Greeting (Name + Subtitle)

                   Expanded(
                     child: Padding(padding: EdgeInsets.fromLTRB(15, 0, 0, 0),child:Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         Text(
                           "Hello ${Hive.box('authBox').get('name') ?? 'User'} ",
                           overflow: TextOverflow.ellipsis,
                           style: TextStyle(
                             fontSize: headerSize + 8,
                             fontWeight: FontWeight.bold,
                             color: Colors.white,
                             shadows: [
                               Shadow(
                                 color: Colors.black.withOpacity(0.3),
                                 offset: const Offset(2, 2),
                                 blurRadius: 4,
                               ),
                             ],
                           ),
                         ),
                         const SizedBox(height: 4),
                         Text(
                           "Let’s start the Repo",
                           style: TextStyle(
                             fontSize: subtextSize,
                             color: Colors.white70,
                             fontWeight: FontWeight.w500,
                           ),
                         ),
                       ],
                     ),),
                   ),

                    // 👉 Right: Pet Icon Button
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.white.withOpacity(0.4),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.pets,
                            color: Colors.white, size: 26),
                        onPressed: () {
                          NavigatorClass.navigateToNextScreen(
                            context,
                            PetListScreen(isAdmin: true),
                            onReturn: () {},
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),


      /// Drawer (Sidebar)
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration:  const BoxDecoration(color:AppColors.white),
              child: Image.asset('assets/images/icon.jpg',fit: BoxFit.fitHeight,)
            ),
            ListTile(
              leading:  const Icon(Icons.settings,color: AppColors.black,),
              title:  Text("Font Setting",style: TextStyle(fontSize: subtextSize),),
              onTap: () {
                NavigatorClass.navigateToNextScreen(context, SettingsPage());
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.lock,color: AppColors.black,),
              title:  Text("Change password",style: TextStyle(fontSize: subtextSize),),
              onTap: () {
                NavigatorClass.navigateToNextScreen(context, ChangePasswordEdit());
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.policy,color: AppColors.black,),
              title:  Text("Privacy policy",style: TextStyle(fontSize: subtextSize),),
              onTap: () {
                Navigator.pop(context);
               // _onItemTapped(1);
              },
            ),

            const Divider(),
            ListTile(
              leading: const Icon(Icons.info_outline,color: AppColors.black,),
              title:  Text("About us",style: TextStyle(fontSize: subtextSize),),
              onTap: () {
                NavigatorClass.navigateToNextScreen(context, AboutUsScreen());
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.download,color: AppColors.black,),
              title:  Text("App info",style: TextStyle(fontSize: subtextSize),),
              onTap: () {
                appInfoPopup(context);
              },
            ),
            Divider(),
            ListTile(
              leading: const Icon(Icons.exit_to_app,color: AppColors.black,),
              title:  Text("logout",style: TextStyle(fontSize: subtextSize),),
              onTap: () {
                NavigatorClass.navigateToFinalScreen(context, LoginScreen());
              },
            ),
            const Divider(),

          ],
        ),
      ),

      /// Body changes with bottom nav
      body: _pages[_selectedIndex],

      /// Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        backgroundColor: AppColors.white,
        selectedIconTheme: const IconThemeData(color: AppColors.buttonColor, size: 30),
        unselectedIconTheme: const IconThemeData(color: AppColors.orange, size: 24),
        onTap: _onItemTapped,
        selectedLabelStyle: const TextStyle(color: AppColors.buttonColor, fontSize: 16),
        unselectedLabelStyle: const TextStyle(color: AppColors.orange, fontSize: 14),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_walk),
            label: "History",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}



