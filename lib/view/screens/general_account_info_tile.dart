import 'package:flutter/material.dart';
import 'package:money_manager_app/helpers/constants/app_dims.dart';
class GeneralAccountInfoTile extends StatelessWidget {
  final String title;
  final IconData leadingIcon;
  final IconData trailingIcon;

  const GeneralAccountInfoTile({
    super.key,
    required this.title,
    required this.leadingIcon,
    required this.trailingIcon
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(leadingIcon),
      title: Text( title,style: TextStyle(fontSize: AppDimensions.fontSizeBody),),
      trailing: Icon(trailingIcon),

    );
  }
}

