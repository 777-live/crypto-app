import 'package:crypto_app/screens/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    // MultiProvider(
    //   providers: [ChangeNotifierProvider(create: (context) => ())],
      
    // ),
     MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Crypto App",
      theme: ThemeData(colorScheme: ColorScheme.light()),
      home: SplashScreen(),
    );
  }
}
