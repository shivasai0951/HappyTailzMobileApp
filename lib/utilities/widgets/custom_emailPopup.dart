import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../constant/appText.dart';
import '../app_colors.dart';
import 'custom_showToast.dart';


class EmailPopup extends StatefulWidget {
  const EmailPopup({super.key});

  @override
  State<EmailPopup> createState() => _EmailPopupState();
}

class _EmailPopupState extends State<EmailPopup> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();

  Future<void> _sendEmail() async {
    final email = _emailController.text.trim();
    final subject = Uri.encodeComponent(_subjectController.text.trim());

    if (email.isEmpty) {

      showCustomToast(
        context: context,
        text: AppText().pleaseEnterAnEmailAddress,
        color: AppColors.red,
      );
      return;
    }

    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=$subject',
    );

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {

      showCustomToast(
        context: context,
        text: AppText().couldNotLaunchEmailApp,
        color: AppColors.red,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Send Email"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _emailController,
            decoration: const InputDecoration(
              labelText: "Recipient Email",
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _subjectController,
            decoration: const InputDecoration(
              labelText: "Subject",
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: _sendEmail,
          child: const Text("Send"),
        ),
      ],
    );
  }
}