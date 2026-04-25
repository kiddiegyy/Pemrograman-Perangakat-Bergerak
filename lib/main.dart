import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider/done_tourism_provider.dart';
import 'main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => DoneTourismProvider(),
      child: MaterialApp(
        title: 'Wisata Surabaya',
        theme: ThemeData(),
        home: const MainScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
