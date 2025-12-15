import 'dart:math';
import 'package:flutter/material.dart';
import '../model/color_model.dart';

class ColorController {
  final ColorModel model = ColorModel(color: Colors.blue);

  Color get color => model.color;

  void changeColor() {
    model.color = Color.fromARGB(
      255,
      Random().nextInt(256),
      Random().nextInt(256),
      Random().nextInt(256),
    );
  }
}
