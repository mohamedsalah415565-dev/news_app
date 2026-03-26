import 'package:flutter/material.dart';
import 'package:news_app/utils/apptheme.dart';

class MainLoadingWidget extends StatelessWidget {
  const MainLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator(color: Apptheme.grey));
  }
}
