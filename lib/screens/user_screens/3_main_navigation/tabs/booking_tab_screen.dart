import 'package:flutter/material.dart';
import 'package:mascan_travel/screens/user_screens/3_main_navigation/widgets/empty_tab_view.dart';

class BookingTabScreen extends StatelessWidget {
  const BookingTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyTabView(
      title: 'Booking',
      subtitle: "Bron qilingan turlar va buyurtmalar shu yerda bo'ladi.",
      icon: Icons.calendar_month_rounded,
    );
  }
}
