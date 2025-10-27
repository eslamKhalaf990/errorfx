import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../consts/const_vars.dart';
import 'default_text.dart';

class DefaultButton extends StatelessWidget {
  const DefaultButton({
    super.key,
    required this.onTap,
    required this.title,
    required this.margin,
    this.isValid,
    this.border,
    this.isLoading, this.icon, this.backgroundColor,
  });

  final void Function() onTap;
  final String title;
  final EdgeInsetsGeometry margin;
  final double? border;
  final bool? isValid;
  final bool? isLoading;
  final Color? backgroundColor;
  final Icon? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundColor ?? (isValid ?? true
            ? Theme.of(context).colorScheme.tertiary
            : Theme.of(context).colorScheme.tertiary.withAlpha(Constants.OPACITY_08)),
        borderRadius: BorderRadius.circular(border ?? 50.0),
        border:  backgroundColor != null ? Border.all(
          color: Theme.of(context).colorScheme.tertiary.withAlpha(Constants.OPACITY_05),
        ) : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(border ?? 50.0),
        child: MaterialButton(
          onPressed: isValid == null || isValid! ? onTap : null,
          child: Center(
            child: isLoading ?? false
                ? SpinKitThreeBounce(
                    size: 20,
                    color: Colors.white,
                  )
                : DefaultText(
                  txt: title,
                  color: backgroundColor == null ? Colors.white : Theme.of(context).colorScheme.tertiary,
                  size: 14,
                ),
          ),
        ),
      ),
    );
  }
}
