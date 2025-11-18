import 'package:flutter/material.dart';
import 'package:quiz_appii/start_screen.dart';
import 'package:quiz_appii/questions.dart';

class MyApp  extends StatefulWidget{
  
 const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Widget? mywidget;
    @override initState(){
      mywidget=StartScreen(changeScreen);
      super.initState();
    }

    void changeScreen(){
      setState((){
        mywidget=Questions();
      });
    }
  @override
  Widget build (BuildContext context,){
    
    
    
    
    
    return MaterialApp(
    home:Scaffold(
      body:Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 69, 12, 169),
                Colors.deepPurpleAccent,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        child:mywidget)
    )
  );
  }
}