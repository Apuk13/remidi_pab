import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:remidi_pab/HalamanDaftar.dart';
import 'package:remidi_pab/WelcomePage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

//Diya Putri Kinanti 1462300202
class _SplashScreenState extends State<SplashScreen> {
  void cekLogin() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool? sudahLogin = prefs.getBool('sudahLogin');

    Future.delayed(Duration(seconds: 3), () {
      if (sudahLogin == true) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Welcome()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Daftar()),
        );
      }
    });
  }

  @override
  void initState() {
    super.initState();
    cekLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff10162F),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png', width: 150, height: 150),

            Container(height: 20),

            Text(
              "SpaceNews Core",
              style: TextStyle(
                fontSize: 26,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            Container(height: 25),

            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
