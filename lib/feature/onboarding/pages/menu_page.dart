import 'package:flutter/material.dart';
import 'package:imtihon_project/core/utils/colors.dart';
import 'package:flutter_svg/svg.dart';
import '../widgets/trending_recipe.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().background,
      appBar: AppBar(
        toolbarHeight: 60,
        backgroundColor: AppColors().background,
        title: Padding(
          padding: EdgeInsets.only(right: 180),
          child: Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hi! Shohnurbek',
                  style: TextStyle(
                    fontSize: 25,
                    color: AppColors().redpink,
                    fontFamily: 'Poppins',
                  ),
                  overflow: TextOverflow.visible,
                ),
                SizedBox(height: 3),
                Text(
                  'What are you cooking today',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white,
                    fontFamily: 'Poppins',
                  ),
                  overflow: TextOverflow.visible,
                ),
              ],
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset('assets/search.svg'),
            style: IconButton.styleFrom(
              backgroundColor: AppColors().pink,
              iconSize: 10,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: 18),
            child: IconButton(
              onPressed: () {},
              icon: SvgPicture.asset('assets/notification.svg'),
              style: IconButton.styleFrom(backgroundColor: AppColors().pink),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: 20,
                    left: 16,
                    right: 14,
                  ),
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors().redpink,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      'Breakfast',
                      style: TextStyle(
                        color: AppColors().white,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: 20,
                    right: 4,
                  ),
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors().background,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      'Lunch',
                      style: TextStyle(
                        color: AppColors().redpink,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: 20,
                    right: 4,
                  ),
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors().background,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      'Dinner',
                      style: TextStyle(
                        color: AppColors().redpink,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: 20,
                    right: 4,
                  ),
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors().background,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      'Vegan',
                      style: TextStyle(
                        color: AppColors().redpink,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: 20,
                    right: 4,
                  ),
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors().background,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      'Drink',
                      style: TextStyle(
                        color: AppColors().redpink,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            child: TrendingRecipe(),
          ),
        ],
      ),
    );
  }
}
