import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:happy_tailz/constant/appText.dart';
import 'package:happy_tailz/utilities/app_colors.dart';

import '../../models/AdminDashboardModel.dart';
import '../../models/walkingRequestModel.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:package_info_plus/package_info_plus.dart';
void appInfoPopup(BuildContext context) async {

  final PackageInfo packageInfo = await PackageInfo.fromPlatform();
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
              Image.asset(AppText().appIcon,height: 80,width: 80,),
              const SizedBox(height: 16),

              /// Name
              const Text(
                "HappyTailZ",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

               Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// test version
                  Text(
                    "Test Version: ${AppText().version}",
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ///app version
                  Text(
                    "App Version: ${packageInfo.version}",
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ///build version
                  Text(
                    "Build Number: ${packageInfo.buildNumber}",
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 20),

                ],
              ),


              /// Close Button (bottom)
              ElevatedButton.icon(
                onPressed: () {
                  _openDistribution();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.buttonColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.download, color: Colors.white),
                label: const Text(
                  "Download latest app",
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

final String distributionUrl = 'https://appdistribution.firebase.google.com/testerapps/com.pro.happy_tailz';
// 🔹 Replace with your Firebase App Distribution link

Future<void> _openDistribution() async {
  final Uri url = Uri.parse(distributionUrl);
  if (await canLaunchUrl(url)) {
    await launchUrl(url, mode: LaunchMode.externalApplication);
  } else {
    throw 'Could not open the link: $url';
  }
}
