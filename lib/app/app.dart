import 'package:flutter/material.dart';

import '../main.dart';
import '../presentation/ui/screens/home_screen.dart';

class  CRUDApp extends StatelessWidget {
  const  CRUDApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomeScreen(),
    );
  }
}