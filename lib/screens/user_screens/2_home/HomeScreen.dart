import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mascan_travel/screens/user_screens/2_home/model/CategoryModel.dart';
import 'package:mascan_travel/screens/user_screens/2_home/model/popular_tour_model.dart';
import 'package:mascan_travel/screens/user_screens/2_home/widgets/ItemCategory.dart';
import 'package:mascan_travel/screens/user_screens/2_home/widgets/item_popular_tour.dart';
import 'package:mascan_travel/utils/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Color(0xFF002D6D),
      backgroundColor: Color(0xFFF5F2F0),
      body: Stack(
        children: [
          // Positioned.fill(
          //   child: Image.asset(
          //     "assets/images/background_images.png",
          //     fit: BoxFit.fill,
          //   ),
          // ),
          Positioned.fill(
            child: Container(color: AppColors.background.withAlpha(50)),
          ),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.only(top: 10, bottom: 20),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Current Location",
                            style: TextStyle(
                              fontSize: 14,
                              color: CupertinoColors.systemGrey,
                            ),
                          ),

                          SizedBox(height: 4),

                          Text(
                            "Tashkent",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),

                      const Spacer(),

                      ClipOval(
                        child: Image.network(
                          "https://i.pinimg.com/736x/a4/98/49/a498494294e2c0b4433d092877df7444.jpg",
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const CircleAvatar(
                              radius: 24,
                              child: Icon(Icons.person),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  height: 45,
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      return ItemCategory(categoryModel: categories[index]);
                    },
                  ),
                ),

                const SizedBox(height: 28),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      const Text(
                        "Popular Destination",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                          color: Colors.black,
                        ),
                      ),

                      const Spacer(),

                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          "View All",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  height: 330,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: popularTours.length,
                    itemBuilder: (context, index) {
                      return ItemPopularTour(tour: popularTours[index]);
                    },
                  ),
                ),

                const SizedBox(height: 28),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      const Text(
                        "Popular Destination",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                          color: Colors.black,
                        ),
                      ),

                      const Spacer(),

                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          "View All",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: popularTours.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(
                        right: 8,
                        left: 8,
                        top: 8,
                        bottom: 8,
                      ),
                      child: ItemPopularTour(
                        tour: popularTours[index],
                        width: double.infinity,
                        height: 260,
                        margin: EdgeInsets.zero,
                      ),
                    );
                  },
                ),

                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
