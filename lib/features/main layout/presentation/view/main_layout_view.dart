import 'package:aleaf/core/widget/nav_bar.dart';
import 'package:flutter/material.dart';

class MainLayoutView extends StatelessWidget {
  const MainLayoutView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(bottomNavigationBar: NavBar());
  }
}
