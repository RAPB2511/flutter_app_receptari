import 'package:flutter/material.dart';

import '../styles/app_styles.dart';

class IconText extends StatelessWidget {
  const IconText({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [Icon(icon), AppStyles.smallSeparator, Text(text)],
    );
  }
}
