import 'package:flutter/material.dart';
import 'package:pemrograman_perangkat_bergerak/tourism_list.dart';
import 'package:google_fonts/google_fonts.dart';
import 'done_tourism_list.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Wisata Surabaya', style: GoogleFonts.monaSans()),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.done_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return const DoneTourismList();
                  },
                ),
              );
            },
          ),
        ],
      ),

      body: const TourismList(),
    );
  }
}
