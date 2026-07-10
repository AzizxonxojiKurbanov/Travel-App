import 'package:flutter/material.dart';
import 'package:mascan_travel/screens/user_screens/3_main_navigation/widgets/empty_tab_view.dart';

class FavouriteTabScreen extends StatelessWidget {
  const FavouriteTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyTabView(
      title: 'Favourite',
      subtitle: "Saqlangan sayohatlaringiz shu yerda ko'rinadi.",
      icon: Icons.favorite_rounded,
    );
  }
}
