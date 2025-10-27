import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../consts/const_vars.dart';

class Loader extends StatelessWidget {
  const Loader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ModalBarrier blocks interactions
        ModalBarrier(
          color: Colors.black.withAlpha(Constants.OPACITY_01),
          dismissible: false, // Prevent dismiss by tapping outside
        ),
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
          child: Container(
            color: Colors.black.withAlpha(Constants.OPACITY_01),
          ),
        ),
        Center(
          child: SpinKitCircle(
            color: Theme.of(context).colorScheme.tertiary,
          ),
        ),
      ],
    );
  }
}