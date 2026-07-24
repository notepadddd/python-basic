
import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color( 0xFFB2DFDB),

      appBar: AppBar(
        backgroundColor: const Color(0xFFB2DFDB), 
        elevation: 0,
        centerTitle: true,
        title: const Text("Welcome", 
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold,
        ),), 
        leading: const Icon(Icons.menu),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text("Welcome Muna", style: TextStyle(fontSize: 34,fontWeight: FontWeight.bold,),),
          const SizedBox(height: 5),
          const Text("We're glad to have you back", style: TextStyle(fontSize: 16, color: Colors.black54),),
          const SizedBox(height: 20),

          Container( padding:const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color:Colors.white, borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                blurRadius: 10,
                offset: const Offset(0, 5),
              )
            ],

          ),
          child: Column(
            children: [
              const Text("profile Details", style: TextStyle(fontWeight: FontWeight.bold,fontSize: 24,color: Color( 0xFF00796B)),),
              const SizedBox(height: 20),
              
              
            ]
          )


        ]
        
        
      )
    )    













