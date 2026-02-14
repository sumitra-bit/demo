import 'package:flutter/material.dart';
import 'package:notekit/home_screen.dart';
import 'package:notekit/style.dart';

void main() {
  runApp(
    MaterialApp(
      theme: style,
      home: Scaffold(body: HomeScreen()),
    ),
  );
}
