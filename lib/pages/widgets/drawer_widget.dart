import 'package:flutter/material.dart';
import 'package:responsive_app/data/states.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: allStates.length +1,
      itemBuilder: (context, index) {
        return index == 0? buildHeader():buildMenuItem(index);
      
    },)
  }
  
  Widget buildMenuItem(int index) {}
  
 Widget buildHeader() => DrawerHeader(decoration: BoxDecoration(image: Ink.image(image: Asset)),)
}