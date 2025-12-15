import 'package:changed/controller/color_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ColorScreen extends StatelessWidget {
  const ColorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ColorProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Color Change App",style: TextStyle(fontWeight: FontWeight.bold),),
      centerTitle: true,
      backgroundColor: Colors.blueAccent,
      foregroundColor: Colors.white,
      ),
      body: Center(
        child: AnimatedContainer(
          duration: Duration(milliseconds: 400),
          height: 150,
          width: 150,
          color: provider.color,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: provider.changeColor,
        child: Icon(Icons.color_lens,color: Colors.blueAccent,),
      ),
    );
  }
}
