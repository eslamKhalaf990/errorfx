import 'package:flutter/material.dart';

import 'default_button.dart';
import 'default_text.dart';

class PopupMessage {
  static bool isBottomSheetOpen = false;

  static void showFeedbackOptions(
    BuildContext context,
    String value,
    void Function() onTap,
  ) {
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.onPrimary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: _feedbackOptions(context, value, onTap),
        );
      },
    );
  }
  static _feedbackOptions(
      BuildContext context,
      String value,
      void Function() pressOptOne,
      ) {
    return Container(
      padding: const EdgeInsets.only(bottom: 10),
      width: double.infinity,
      height: 200,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // icon
          Expanded(
            child: Column(
              children: [
                // title
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 15.0),
                    child: DefaultText(
                      txt: value,
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // okay btn
          DefaultButton(
            title: "confirm",
            margin: const EdgeInsets.symmetric(vertical: 5),
            onTap: pressOptOne,
          ),
          DefaultButton(
            title: "cancel",
            margin: const EdgeInsets.symmetric(vertical: 5),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  static void showFeedBackMessage(BuildContext context, String value, bool state) {
    // Check if a Bottom Sheet is currently open
    if (!isBottomSheetOpen) {
      isBottomSheetOpen = true;
      showModalBottomSheet(
        isDismissible: false,
        context: context,
        useSafeArea: true,
        showDragHandle: true,
        backgroundColor: Theme.of(context).colorScheme.onPrimary,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (BuildContext context) {
          return PopScope(
            onPopInvokedWithResult: (bool didPop, dynamic result) {
              if (didPop) {

                // If the user dismissed the bottom sheet
                isBottomSheetOpen = false;
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: _feedbackContent(context, value, state),
            ),
          );
        },
      );
    }
  }

  static _feedbackContent(BuildContext context, String value, bool state) {
    return Container(
      padding: const EdgeInsets.only(bottom: 10),
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          // icon
          Column(
            children: [
              //done icon
              state
                  ? Image.asset("assets/icons/done.png", width: 80)
                  : Image.asset("assets/icons/error.png", width: 80),

              // title
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  value,
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),

          // okay btn
          DefaultButton(
            title: "confirm",
            margin: const EdgeInsets.symmetric(vertical: 5),
            onTap: () {
              isBottomSheetOpen = false;
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  static void signInFirst(BuildContext context, String value, bool state) {
    // Check if a Bottom Sheet is currently open
    if (!isBottomSheetOpen) {
      isBottomSheetOpen = true;
      showModalBottomSheet(
        isDismissible: false,
        context: context,
        useSafeArea: true,
        showDragHandle: true,
        backgroundColor: Theme.of(context).colorScheme.onPrimary,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (BuildContext context) {
          return PopScope(
            onPopInvokedWithResult: (bool didPop, dynamic result) {
              if (didPop) {

                // If the user dismissed the bottom sheet
                isBottomSheetOpen = false;
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: _signInContent(context, value, state),
            ),
          );
        },
      );
    }
  }

  static _signInContent(BuildContext context, String value, bool state) {
    return Container(
      padding: const EdgeInsets.only(bottom: 10),
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          // icon
          Column(
            children: [
              //done icon
              state
                  ? Image.asset("assets/icons/done.png", width: 80)
                  : Image.asset("assets/icons/error.png", width: 80),

              // title
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  value,
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),

          // okay btn
          DefaultButton(
            title: "Sign In",
            margin: const EdgeInsets.symmetric(vertical: 5),
            onTap: () {
              isBottomSheetOpen = false;
              Navigator.pushNamed(context, "/sign_in");
            },
          ),
        ],
      ),
    );
  }
}
