import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class FontSizeProvider with ChangeNotifier {
  double _headerSize = 16.0;
  double _subtextSize = 14.0;

  double get headerSize => _headerSize;
  double get subtextSize => _subtextSize;

  FontSizeProvider() {
    _loadFontSizes();
  }

  void _loadFontSizes() {
    var box = Hive.box('settings');
    _headerSize = box.get('headerSize', defaultValue: 16.0);
    _subtextSize = box.get('subtextSize', defaultValue: 14.0);
    notifyListeners();
  }

  void setHeaderSize(double newSize) {
    _headerSize = newSize;
    var box = Hive.box('settings');
    box.put('headerSize', newSize);
    notifyListeners();
  }

  void setSubtextSize(double newSize) {
    _subtextSize = newSize;
    var box = Hive.box('settings');
    box.put('subtextSize', newSize);
    notifyListeners();
  }
}