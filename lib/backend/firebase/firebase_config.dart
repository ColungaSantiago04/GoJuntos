import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDhryrq9WI5wJ8DUdSq_Tx64e-TgEitVH8",
            authDomain: "proyectofinal-31e36.firebaseapp.com",
            projectId: "proyectofinal-31e36",
            storageBucket: "proyectofinal-31e36.firebasestorage.app",
            messagingSenderId: "251564229611",
            appId: "1:251564229611:web:4e2abf06edabe4ffda8fae"));
  } else {
    await Firebase.initializeApp();
  }
}
