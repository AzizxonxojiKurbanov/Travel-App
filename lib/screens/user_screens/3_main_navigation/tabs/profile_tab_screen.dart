import 'package:flutter/material.dart';
import 'package:mascan_travel/screens/user_screens/3_main_navigation/widgets/empty_tab_view.dart';

class ProfileTabScreen extends StatelessWidget {
  const ProfileTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyTabView(
      title: 'Profile',
      subtitle: "Profil ma'lumotlari va sozlamalar shu ekranda turadi.",
      icon: Icons.person_rounded,
    );
  }
}
