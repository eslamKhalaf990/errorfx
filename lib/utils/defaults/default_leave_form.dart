import 'package:flutter/material.dart';
import '../consts/const_vars.dart';
import '../helpers/date.dart';

class DefaultLeaveForm extends StatelessWidget {
  const DefaultLeaveForm({
    super.key,
    required this.title,
    required this.controller,
    this.validation,
    required this.numberOfLines,
    this.icon,
    this.readOnly,
  });

  final String title;
  final int numberOfLines;
  final TextEditingController controller;
  final String? Function(String?)? validation;
  final IconData? icon;
  final bool? readOnly;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: 13,
      readOnly: readOnly ?? false,
      minLines: numberOfLines,
      controller: controller,
      cursorColor: Theme.of(context).colorScheme.tertiary.withAlpha(Constants.OPACITY_05),
      keyboardType: TextInputType.multiline,
      decoration: InputDecoration(
        suffixIcon: icon == null
            ? null
            : IconButton(
                onPressed: () async {
                  final DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2100),
                    builder: (BuildContext context, Widget? child) {
                      return Theme(
                        data: Theme.of(context).copyWith(
                          colorScheme: ColorScheme.dark(
                            primary: Theme.of(context).colorScheme.tertiary,
                            onPrimary: Theme.of(context).colorScheme.onPrimary,
                            surface: Theme.of(context).colorScheme.surface,
                            onSurface: Theme.of(context).colorScheme.onSurface,
                          ),
                          textButtonTheme: TextButtonThemeData(
                            style: TextButton.styleFrom(
                              foregroundColor: Theme.of(context).colorScheme.tertiary,
                            ),
                          ),
                        ),
                        child: child!,
                      );
                    },
                  );
                  controller.text = DateHelper.formatDatePicker(picked!.toString());
                },
                icon: Icon(
                  icon,
                  color: Theme.of(context).colorScheme.tertiary,
                ),
              ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surface,
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.tertiary.withAlpha(Constants.OPACITY_03),
            ),
            borderRadius: Constants.BORDER_RADIUS_15),
        errorStyle: TextStyle(color: Colors.red.shade300),
        border: OutlineInputBorder(
            borderSide: BorderSide(color: Theme.of(context).colorScheme.onPrimary),
            borderRadius: Constants.BORDER_RADIUS_15),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.blue.shade400.withAlpha(Constants.OPACITY_08),
            ),
            borderRadius: Constants.BORDER_RADIUS_15),
        hintText: title,
        hintStyle: TextStyle(fontSize: 14),
      ),
      validator: validation,
    );
  }
}