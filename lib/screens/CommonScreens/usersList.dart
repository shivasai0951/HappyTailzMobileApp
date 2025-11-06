import 'package:flutter/material.dart';
import 'package:happy_tailz/constant/appText.dart';
import 'package:happy_tailz/utilities/app_colors.dart';
import '../../models/UserModel.dart';
import '../../Repo/UserService.dart';
import '../../utilities/FontSizeProvider.dart';
import '../../utilities/NextScreen_Utility.dart';
import '../../utilities/widgets/custom_appbar.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/widgets/custom_showToast.dart';
import '../../utilities/widgets/custom_textfield.dart';

import 'package:provider/provider.dart';

import '../forms/Add_Edit_UserForm.dart';



class UserListScreen extends StatefulWidget {
  bool? isAdmin;
  UserListScreen ({ Key? key,required this.isAdmin }): super(key: key);
  @override
  _UserListScreenState createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  String selectedRole = "user"; // default
  List<UserModel> users = [];
  bool loading = false;

  Future<void> _searchUsers() async {
    setState(() => loading = true);
    try {
      final data = await UserService.fetchUsers(selectedRole);
      setState(() => users = data);
    } catch (e) {

      showCustomToast(
        context: context,
        text: "Error: $e",
        color: AppColors.red,
      );
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {


    double headerSize = Provider.of<FontSizeProvider>(context).headerSize;
    double subtextSize = Provider.of<FontSizeProvider>(context).subtextSize;

    return Scaffold(
      backgroundColor: AppColors.white,

      appBar: CustomAppbar(
        title: AppText().userList,
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            /// Dropdown + Search Button
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedRole,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12),
                    ),
                    items: ["admin", "user", "driver"]
                        .map((role) => DropdownMenuItem(
                      value: role,
                      child: Text(role),
                    ))
                        .toList(),
                    onChanged: (val) {
                      setState(() => selectedRole = val!);
                    },
                  ),
                ),
                SizedBox(width: 10),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.buttonColor,
                    iconColor: AppColors.white,
                      ),

                  icon: Icon(Icons.search),
                  label: Text("Search", style:  TextStyle(color: AppColors.white)),
                  onPressed: _searchUsers,
                )
              ],
            ),

            SizedBox(height: 15),

            /// List of Users
            Expanded(
              child: loading
                  ? Center(child: CircularProgressIndicator())
                  : users.isEmpty
                  ? Center(child: Text(AppText().noUsersFound))
                  : ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  return Card(
                    margin: EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// Profile Icon
                          Icon(Icons.person,
                              size: 40, color: Colors.green),
                          SizedBox(width: 12),

                          /// User Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(user.name,
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16)),
                                SizedBox(height: 4),
                                Text(user.email,
                                    style: TextStyle(fontSize: 14)),
                                SizedBox(height: 4),
                                Text(user.role,
                                    style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 14)),
                              ],
                            ),
                          ),


                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
