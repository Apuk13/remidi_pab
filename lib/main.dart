import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:remidi_pab/SplashScreen.dart';
import 'firebase_options.dart';

//Diya Putri Kinanti 1462300202
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}
