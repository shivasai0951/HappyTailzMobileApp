import 'package:flutter/material.dart';
import 'package:happy_tailz/constant/appText.dart';
import 'package:happy_tailz/utilities/app_colors.dart';
import 'package:provider/provider.dart';

import '../../utilities/FontSizeProvider.dart';
import '../../utilities/widgets/custom_appbar.dart';


class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final fontSizeProvider = Provider.of<FontSizeProvider>(context);

    return Scaffold(
      appBar: CustomAppbar(
        title: AppText().settings,
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,),
      backgroundColor: AppColors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Adjust Header Font Size',
              style: TextStyle(fontSize: fontSizeProvider.headerSize),
            ),
            Slider(
              min: 10,
              max: 30,
              activeColor: AppColors.buttonColor,
              inactiveColor: AppColors.black,
              value: fontSizeProvider.headerSize,
              onChanged: (value) {
                fontSizeProvider.setHeaderSize(value);
              },
            ),
            Text(
              'Header Font Size: ${fontSizeProvider.headerSize.toStringAsFixed(1)}',
            ),
            SizedBox(height: 20),
            Text(
              AppText().adjustSubtextFontSize,
              style: TextStyle(fontSize: fontSizeProvider.subtextSize),
            ),
            Slider(
              min: 10,
              max: 30,
              activeColor: AppColors.buttonColor,
              inactiveColor: AppColors.black,
              value: fontSizeProvider.subtextSize,
              onChanged: (value) {
                fontSizeProvider.setSubtextSize(value);
              },
            ),
            Text(
              '${AppText().subtextFontSize}: ${fontSizeProvider.subtextSize.toStringAsFixed(1)}',
            ),
          ],
        ),
      ),
    );
  }
}
