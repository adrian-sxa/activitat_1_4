import 'package:activitat_1_4/styles/app_styles.dart';
import 'package:flutter/material.dart';

class InfoItem extends StatelessWidget {
  const InfoItem({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: AppStyles.grey, size: 20),
              SizedBox(width: 10),
              Text(title, style: TextStyle(color: AppStyles.grey)),
            ],
          ),
          Text(value),
        ],
      ),
    );
  }
}
