import 'package:flutter/material.dart';

class Nebulae extends StatelessWidget{
  const Nebulae({super.key});

  @override
  Widget build(BuildContext context) {
  return  Scaffold(
  appBar: AppBar(backgroundColor: Colors.pinkAccent,),
  body:Container(
  color: Colors.black,
  child:  Column(
  children: [
  // Image section
  Expanded(
  flex: 2,
  child: Padding(
  padding: const EdgeInsets.all(8.0),
  child: Image.asset(
  'assets/nebulae.jpg', // Replace with your image URL
  fit: BoxFit.cover,
  ),
  ),
  ),
    Expanded(
      flex: 2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.asset(
          'assets/nebulae1.jpg', // Replace with your image URL
          fit: BoxFit.cover,
        ),
      ),
    ),
    Expanded(
      flex: 2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.asset(
          'assets/nebulae2.jpg', // Replace with your image URL
          fit: BoxFit.cover,
        ),
      ),
    ),
  // Scrollable text section
  const Expanded(
  flex: 3,
  child: Padding(
  padding: EdgeInsets.all(16.0),
  child: SingleChildScrollView(
  child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
  // Title
  Center(
  child: Text(
  'NEBULAE',
  style: TextStyle(
  color: Colors.white,
  fontSize: 24,
  fontWeight: FontWeight.bold,
  ),
  ),
  ),
  SizedBox(height: 16),

  // Section: Encyclopedia

        Text(
        'A nebula is a vast cloud of gas and dust in space, often many light-years across, where stars can form or where remnants of stars can be found. Nebulae are some of the most visually stunning objects in the universe, and they play crucial roles in the life cycles of stars.',
      style: TextStyle(
       color: Colors.white,
       fontSize: 16,
      ),
   ),
  SizedBox(height: 32),


  ],
  ),
  ),
  ),
  ),
  ],
  ),
  ),
  );
  }
  }