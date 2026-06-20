import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login.dart';
import 'home.dart';
import 'config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final sh = await SharedPreferences.getInstance();

  // Store default backend urls
  await sh.setString("url", AppConfig.apiUrl);
  await sh.setString("img_url", AppConfig.imgUrl);

  // Check login status
  String? lid = sh.getString("lid");

  runApp(MyApp(isLoggedIn: lid != null && lid.isNotEmpty));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "RISKLY",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        fontFamily: "Roboto",
      ),
      home: isLoggedIn ? Home() : LoginPage(),
    );
  }
}
