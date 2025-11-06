import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';


Future<void> _launchUrl(url) async {
  if (!await launchUrl(url)) {
    throw Exception('Could not launch $url');
  }
}