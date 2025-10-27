import 'dart:io';
import 'package:firebase_core/firebase_core.dart';

class FirebaseConfig {
  static FirebaseOptions? options() {
    FirebaseOptions androidConfiguration = FirebaseOptions(
      apiKey: "AIzaSyCVwoI78MOVwsVyYFHEN46QjeRGPY6aCtA",
      appId: "1:864679959037:android:57df10cfc4c9b51d712194",
      messagingSenderId: "864679959037",
      projectId: "fitplus-90796",
    );

    FirebaseOptions iosConfiguration = FirebaseOptions(
      apiKey: "AIzaSyBD-wCAgZk0REQDbQ9R93h5wo_YX6umJGM",
      appId: "1:864679959037:ios:e81f41a8dfe4d3e2712194",
      messagingSenderId: "864679959037",
      projectId: "fitplus-90796",
    );

    if (Platform.isIOS) {
      return iosConfiguration;
    } else if (Platform.isAndroid) {
      return androidConfiguration;
    } else {
      return null;
    }
  }
}
