import 'dart:io';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class DefaultAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DefaultAppBar({super.key, required this.title, this.titleColor, this.backgroundColor,
    this.isNavigateBack, this.action, this.isHome, this.height});
  final String title;
  final Color? titleColor;
  final Color? backgroundColor;
  final bool? isNavigateBack;
  final Widget? isHome;
  final double? height;
  final List<Widget>? action;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: false,
      automaticallyImplyLeading: false,
      leading: isNavigateBack == null || isNavigateBack == true ? IconButton(
        onPressed: () async {
          Navigator.pop(context);
          FocusScope.of(context).unfocus();
        },
        icon: Platform.isAndroid
            ? Icon(Iconsax.arrow_left_2_copy ,color: titleColor, size: 20,)
            : Icon(Iconsax.arrow_left_2_copy, color: titleColor, size: 20,),
      ) : null,
      actions: action,
      toolbarHeight: 60,
      backgroundColor: backgroundColor ?? Colors.transparent,
      title: isHome ?? Padding(
        padding: const EdgeInsets.only(top: 0.0),
        child: Text(
          title,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.left,
          style:  TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: titleColor,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize =>  Size.fromHeight(height ?? 56.0);
}