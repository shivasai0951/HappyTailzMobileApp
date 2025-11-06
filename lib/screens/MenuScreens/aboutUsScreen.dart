import 'package:flutter/material.dart';
import 'package:happy_tailz/constant/appText.dart';
import 'package:happy_tailz/utilities/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../utilities/widgets/custom_appbar.dart';
import '../../utilities/widgets/custom_emailPopup.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppbar(
        title: AppText().aboutUs,
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 40),

          // App Icon (big at top center)
          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.white,
            child: ClipOval(
              child: Image.asset(
                AppText().appIcon,
                fit: BoxFit.cover,
                width: 120,  // diameter = 2 * radius
                height: 120,
              ),
            ),
          ),

          const SizedBox(height: 50),

          // Row with 3 circular icons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCircleIcon(AppText().gmail, Colors.red, () {
                showDialog(
                  context: context,
                  builder: (context) => const EmailPopup(),
                );
              }),
              const SizedBox(width: 30),
              _buildCircleIcon(AppText().inst, Colors.pink, () async {
                _openInstagram();
              }),
              const SizedBox(width: 30),
              _buildCircleIcon(AppText().youtube, Colors.redAccent, () {
                // YouTube action
              }),
            ],
          ),
        ],
      ),
    );
  }

  // Reusable circular icon button
  Widget _buildCircleIcon(String type, Color color, VoidCallback onTap) {
   if(type=="Instagram"){
     return InkWell(
       onTap: onTap,
       borderRadius: BorderRadius.circular(50),
       child:  CircleAvatar(
         radius: 40,
         backgroundColor: Colors.white,
         child: ClipOval(
           child: Image.asset(
             AppText().instagramLogo,
             fit: BoxFit.cover,
             width: 80,
             height: 80,
           ),
         ),
       ),
     );
   }else if(type=="Youtube"){
     return InkWell(
       onTap: onTap,
       borderRadius: BorderRadius.circular(50),
       child:  CircleAvatar(
         radius: 40,
         backgroundColor: Colors.white,
         child: ClipOval(
           child: Image.asset(
             AppText().youtubeLogo,
             fit: BoxFit.cover,
             width: 80,  // diameter = 2 * radius
             height: 80,
           ),
         ),
       ),
     );
   }else{
     return InkWell(
       onTap: onTap,
       borderRadius: BorderRadius.circular(50),
       child:  CircleAvatar(
         radius: 40,
         backgroundColor: Colors.white,
         child: ClipOval(
           child: Image.asset(
             AppText().gmailLogo,
             fit: BoxFit.cover,
             width: 80,  // diameter = 2 * radius
             height: 80,
           ),
         ),
       ),
     );
   }
  }
}


Future<void> _openInstagram() async {
  final String nativeUrl = AppText().instagramLink;
  final String webUrl = AppText().instagramWebUrlLink;

  // Try to open in Instagram app first
  if (await canLaunchUrl(Uri.parse(nativeUrl))) {
    await launchUrl(Uri.parse(nativeUrl));
  } else {
    // If app not installed → open in browser
    await launchUrl(Uri.parse(webUrl), mode: LaunchMode.externalApplication);
  }
}
