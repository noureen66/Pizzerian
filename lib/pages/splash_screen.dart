//Resources
// (CircularProgressIndicator class)
// https://api.flutter.dev/flutter/material/CircularProgressIndicator-class.html?_gl=1*nojzh*_ga*MTg4NjQ2ODEwNy4xNzc1MDM4NjQ2*_ga_04YGWK0175*czE3NzUwNzAwMTgkbzIkZzEkdDE3NzUwNzAzMzUkajMxJGwwJGgw

//(Future.delayed)
//https://docs.flutter.dev/app-architecture/design-patterns/optimistic-state

//initState

import 'package:flutter/material.dart';
import 'package:my_app/pages/login.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red[800],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Title
            Text(
              "Pizzerian 🍕",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            SizedBox(height: 20),

            // Loading
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
