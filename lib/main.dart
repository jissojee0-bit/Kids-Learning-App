
import 'package:flutter/material.dart';

void main(){
  runApp(const KidsLearningApp());
}

class KidsLearningApp extends StatelessWidget{
  const KidsLearningApp ({super.key});
@override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:'Kids Learning App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Comic Sans MS',
        primarySwatch: Colors.blue,
        useMaterial3: true,
        //colors for kids
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        brightness: Brightness.light,
        //elevated button theme
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            elevation: 5,
          ),
        ),
        //card theme for kids
        cardTheme: CardThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 5,
        ),
      ),
    
      home: const HomeScreen(),
  );
  }
}
