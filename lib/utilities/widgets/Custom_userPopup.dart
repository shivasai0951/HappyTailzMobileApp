import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../models/AdminDashboardModel.dart';
import '../../models/walkingRequestModel.dart';

void showUserPopup(BuildContext context, List<Recent>? recentUsers, int index) {
  final user = recentUsers![index]; // the selected user

  showDialog(
    context: context,
    barrierDismissible: true, // tap outside to close
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Close Button (top right)
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.black54),
                   onPressed: () { Navigator.of(context).pop(); },
                ),
              ),

              /// User Image
              user.image != null
                  ? Center(
                  child:Image.memory(
                    base64Decode(user.image!.data.toString()),
                    height: 150,
                    width: 150,
                  ) ):
              Center(
                child:Container(
                  height: 150,
                  width: 150,
                  color: Colors.grey[300],
                  child: Center(
                    child: Text("No image"),
                  ),
                ),
              ) ,
              const SizedBox(height: 16),

              /// Name
              Text(
                user.name ?? "Unknown User",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),




              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// User Type / Role
                  Text(
                    "Role: ${userRoleReturn(user.role??'N/A')}",
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 5),
                  /// Additional Info (Optional)
                  if (user.email != null)
                    Text("Email: ${user.email!}", style: const TextStyle(color: Colors.black54)),
                  const SizedBox(height: 5),
                  if (user.contact != null)
                    Text("Contact: ${user.contact!}", style: const TextStyle(color: Colors.black54)),
                  const SizedBox(height: 5),
                  if (user.address != null)
                    Text("Address: ${user.address!}", style: const TextStyle(color: Colors.black54)),
                  const SizedBox(height: 20),
                ],
              ),


              /// Close Button (bottom)
              ElevatedButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.close, color: Colors.white),
                label: const Text(
                  "Close",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

userRoleReturn(String userRoleText) {
  if (userRoleText == "admin") {
    return "Admin";
  }else if(userRoleText == "user"){
    return "User";
  }else{
    return 'Driver';
  }

}



