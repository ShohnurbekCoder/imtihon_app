import 'dart:async';
import 'package:flutter/material.dart';
import 'package:imtihon_project/core/utils/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'menu_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MenuPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().redpink,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 152.67,
              height: 152.67,
              decoration: BoxDecoration(
                color: AppColors().white,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset('assets/qoshiq.svg'),
                    SizedBox(width: 12),
                    SvgPicture.asset('assets/vilka.svg'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 12),
            Text(
              'DishDash',
              style: TextStyle(
                fontSize: 55,
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
                color: AppColors().white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
