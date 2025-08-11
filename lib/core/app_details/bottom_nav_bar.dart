import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../utils/colors.dart';


class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 34),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          width: 280.94,
          height: 56,
          decoration: BoxDecoration(
            color: AppColors().ochroqpink,
            borderRadius: BorderRadiusGeometry.circular(33),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () {},
                icon: SvgPicture.asset("assets/home.svg"),
              ),
              IconButton(
                onPressed: () {},
                icon: SvgPicture.asset("assets/community.svg"),
              ),
              IconButton(
                onPressed: () {},
                icon: SvgPicture.asset("assets/categories.svg"),
              ),
              IconButton(
                onPressed: () {},
                icon: SvgPicture.asset("assets/profile.svg"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
