import 'package:flutter/material.dart';
import 'package:single_page_implementation/contants/app_colors.dart';

class Blankscreen extends StatefulWidget {
  const Blankscreen({super.key});

  @override
  State<Blankscreen> createState() => _BlankscreenState();
}

class _BlankscreenState extends State<Blankscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: AppColors.color584861
        ),
      ),
    );
  }
}