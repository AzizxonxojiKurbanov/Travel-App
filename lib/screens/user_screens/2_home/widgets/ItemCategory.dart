import 'package:flutter/cupertino.dart';
import 'package:mascan_travel/screens/user_screens/2_home/model/CategoryModel.dart';

class ItemCategory extends StatelessWidget {
  final CategoryModel _categoryModel;

  const ItemCategory({super.key, required this._categoryModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Text(
          _categoryModel.title,
          style: TextStyle(color: CupertinoColors.black),
        ),
      ),
    );
  }
}
