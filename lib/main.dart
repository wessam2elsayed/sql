import 'package:flutter/material.dart';
import 'package:sql/db/data_base_helper.dart';
import 'package:sql/screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DataBaseHelper.instance.initDb();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp( 
      debugShowCheckedModeBanner: false,
     
      home: HomeScreen(),
    );
  }
}
