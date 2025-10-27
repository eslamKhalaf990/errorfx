import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:provider/provider.dart';
import '../consts/const_vars.dart';

class DefaultFormField extends StatelessWidget {
  const DefaultFormField({
    super.key,
    this.initValue,
    this.hintValue,
    this.labelValue,
    this.iconData,
    this.controller,
    required this.hide,
    this.iconButton,
    required this.isPasswordField,
    this.validation,
    this.border,
    this.backColor,
    required this.isAuthentication,
  });

  final TextEditingController? controller;
  final String? initValue;
  final String? hintValue;
  final String? labelValue;
  final IconData? iconData;
  final bool hide;
  final bool isPasswordField;
  final bool isAuthentication;
  final IconButton? iconButton;
  final BorderRadius? border;
  final String? Function(String?)? validation;
  final Color? backColor;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: hide,
      controller: controller,
      initialValue: initValue,
      cursorColor: Theme.of(context).colorScheme.tertiary.withAlpha(Constants.OPACITY_08),
      decoration: InputDecoration(
        filled: true,
        fillColor: backColor ?? Theme.of(context).colorScheme.onPrimary,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: backColor ?? Theme.of(context).colorScheme.tertiary.withAlpha(Constants.OPACITY_01),
          ),
          borderRadius: border == null ? Constants.BORDER_RADIUS_50 : border!,
        ),
        errorStyle: TextStyle(color: Colors.red.shade300),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: backColor ?? Colors.red.shade700.withAlpha(Constants.OPACITY_03),
          ),
          borderRadius: border == null ? Constants.BORDER_RADIUS_50 : border!,
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: backColor ?? Colors.red.shade500.withAlpha(Constants.OPACITY_05),
          ),
          borderRadius: border == null ? Constants.BORDER_RADIUS_50 : border!,
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
          borderRadius: border == null ? Constants.BORDER_RADIUS_50 : border!,
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.tertiary.withAlpha(Constants.OPACITY_03),
          ),
          borderRadius: border == null ? Constants.BORDER_RADIUS_50 : border!,
        ),
        suffixIcon: isPasswordField
            ? Container(
                margin: const EdgeInsets.only(right: 15),
                child: InkWell(
                  onTap: () {
                    // Provider.of<UserViewModel>(context, listen: false).changeObscureText();
                  },
                  child: Icon(Iconsax.eye, color: Theme.of(context).colorScheme.tertiary, size: 20),
                ),
              )
            : null,
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 5),
          child: Icon(iconData, color: Theme.of(context).colorScheme.tertiary, size: 20),
        ),
        hintText: hintValue,
        hintStyle: TextStyle(color: Colors.grey, fontSize: 15),
        labelStyle: TextStyle(color: Colors.grey, fontSize: 15),
        labelText: labelValue,
      ),
      validator: validation,
    );
  }
}
