
import 'dart:convert';
import 'package:provider/provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:happy_tailz/utilities/app_colors.dart';
import '../../models/profile_model.dart';
import '../../Repo/Profile_service.dart';
import '../../utilities/FontSizeProvider.dart';
import '../../utilities/NextScreen_Utility.dart';
import '../../utilities/widgets/custom_loader.dart';
import '../CommonScreens/petsList.dart';
import '../CommonScreens/userProfileEdit.dart';

class AdminProfile extends StatefulWidget {
  const AdminProfile({super.key});

  @override
  State<AdminProfile> createState() => _AdminProfileState();
}
class _AdminProfileState extends State<AdminProfile> {



  profileModel? _profileobj;

  Map<String, dynamic>? _profile;
  String? _error;


  final ProfileService _profileService = ProfileService();
  void _fetchProfile() async {
    final result = await _profileService.getProfile();

    if (result['success']) {
      setState(() {
        _profileobj = profileModel.fromJson(result['data']); // ✅ Parse into model
      });
    } else {
      setState(() {
        _error = result['message'];

      });
    }
  }


  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }


  @override
  Widget build(BuildContext context) {
    double headerSize = Provider.of<FontSizeProvider>(context).headerSize;
    double subtextSize = Provider.of<FontSizeProvider>(context).subtextSize;
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: _profileobj == null
          ?   GifLoader()
          : SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 10.0, left: 16, right: 16),
          child: Column(
            children: [
              /// Profile Image Card
              Card(
                elevation: 10,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      /// Profile Image
                      /* Hero(
                            tag: "profile-pic",
                            child: CircleAvatar(
                              radius: 60,
                              backgroundColor: Colors.grey[300],
                              backgroundImage:
                              _profileobj!.img?.data != null
                                  ? MemoryImage(base64Decode(
                                  _profileobj!.img!.data!))
                                  : null,
                              child: _profileobj!.img?.data == null
                                  ? const Icon(Icons.person,
                                  size: 80, color: Colors.white70)
                                  : null,
                            ),
                          ),*/
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Hero(
                            tag: "profile-pic",
                            child: CircleAvatar(
                              radius: 60,
                              backgroundColor: Colors.grey[300],
                              backgroundImage: _profileobj!.img?.data != null
                                  ? MemoryImage(base64Decode(_profileobj!.img!.data!))
                                  : null,
                              child: _profileobj!.img?.data == null
                                  ? const Icon(Icons.person, size: 80, color: Colors.white70)
                                  : null,
                            ),
                          ),

                          /// Edit icon positioned at bottom right of the avatar
                          Positioned(
                            bottom: 4,
                            right: 8,
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.buttonColor,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(20),
                                onTap: () {

                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => UserProfileEdit(profile: _profileobj!),
                                    ),
                                  ).then((_) {
                                    // Refresh profile if needed
                                    _fetchProfile();
                                  });
                                },
                                child: const Padding(
                                  padding: EdgeInsets.all(6.0),
                                  child: Icon(
                                    Icons.edit,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),


                      const SizedBox(height: 16),

                      /// User Name
                      Text(
                        _profileobj!.name ?? "No Name",
                        style:  TextStyle(
                          fontSize: headerSize+5,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _profileobj!.email ?? "",
                        style: TextStyle(
                            fontSize: headerSize-2,
                            color: Colors.grey[600],
                            fontStyle: FontStyle.italic),
                      ),
                      const SizedBox(height: 20),

                      /// Divider
                      Divider(
                        color: Colors.grey[300],
                        thickness: 1,
                      ),

                      const SizedBox(height: 10),

                      /// Info List
                      _infoTile(Icons.phone, "Contact",
                          _profileobj!.contact ?? "—", Colors.orange,subtextSize),
                      const SizedBox(height: 12),
                      _infoTile(Icons.location_on, "Address",
                          _profileobj!.address ?? "—", Colors.red,subtextSize),

                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              GestureDetector(
                onTap: (){
                  NavigatorClass.navigateToNextScreen(context, PetListScreen(isAdmin: true,),onReturn: (){
                  });
                },
                child: Container(
                  height: 100,
                  width: MediaQuery.of(context).size.width-50 ,
                  child: Card(
                    color: AppColors.buttonColor,
                    child: Center(
                      child: Text("Pet Details",style: TextStyle(color: AppColors.white,fontSize: headerSize),),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  /// Info Row Widget
  Widget _infoTile(IconData icon, String label, String value, Color color,var subtextSize) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style:  TextStyle(
                      fontSize: subtextSize, fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(fontSize: subtextSize, color: Colors.grey[800]),
              ),
            ],
          ),
        ),
      ],
    );
  }
}