import 'package:flutter/material.dart';
import 'package:news_app/home/category_fragment/caregory_fragment.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text('Home', style: textTheme.headlineLarge)),
      body: CaregoryFragment(),
    );
  }
}
