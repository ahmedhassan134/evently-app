import 'package:evenly/core/utiles/app_routes.dart';
import 'package:evenly/l10n/app_localizations.dart';
import 'package:evenly/ui/home_screen/tabs/favourite/favourite_screen.dart';
import 'package:evenly/ui/home_screen/tabs/home/home.dart';
import 'package:evenly/ui/home_screen/tabs/profile/profile.dart';
import 'package:flutter/material.dart';

import '../../core/utiles/app_assets.dart';
import '../../core/utiles/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> screen = [Home(), FavouriteScreen(), Profile()];
  int cIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screen[cIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(AppRoutes.addEvent);
        },
        child: Icon(Icons.add, size: 24,color: AppColors.whiteColor,),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: cIndex,

        onTap: (index) {
          cIndex = index;
          setState(() {});
        },

        items: [
          customItem(index: 0, icon: Icon(Icons.home), label: AppLocalizations.of(context)!.home),
          customItem(
            index: 1,
            icon: Icon(Icons.favorite_border),
            label: AppLocalizations.of(context)!.favourite,
          ),
          customItem(index: 2, icon: Icon(Icons.person), label:  AppLocalizations.of(context)!.profile),
        ],
      ),
    );
  }

  BottomNavigationBarItem customItem({
    required Widget icon,
    required int index,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: bottomIcon(icon: icon, index: index),
      label: label,
    );
  }

  Widget bottomIcon({required int index, required Widget icon}) {
    return icon;
  }
}
