import 'package:flutter/material.dart';
import '../controller/color_controller.dart';

class ColorProvider extends ChangeNotifier {
  final ColorController _controller = ColorController();

  Color get color => _controller.color;

  void changeColor() {
    _controller.changeColor();
    notifyListeners(); 
  }
}
