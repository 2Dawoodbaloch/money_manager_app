import 'package:flutter/material.dart';
class ProfileAccountInfoTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData leadingIcon;
  final IconData trailingIcon;

  const ProfileAccountInfoTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leadingIcon,
    required this.trailingIcon
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(leadingIcon),
      title: Text( title),
      subtitle: Text(subtitle),
      trailing: Icon(trailingIcon),

    );
  }
}

