import 'package:errorfx/utils/consts/const_vars.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:provider/provider.dart';

class DefaultBottomBar extends StatelessWidget {
  DefaultBottomBar({super.key});

  final List<Widget> navBar = [
    const Icon(Iconsax.home_1_copy, size: 20,),
    const Icon(Iconsax.category_copy, size: 20,),
    const SizedBox(height: 21,),
    const Icon(Iconsax.profile_circle_copy, size: 20,),
    const Icon(Iconsax.setting_2_copy, size: 20,),
  ];

  final List<Widget> activeNavBar = [
    const Icon(Iconsax.home_1_copy, size: 20, color: Colors.white,),
    const Icon(Iconsax.category_copy, size: 20,color: Colors.white),
    const SizedBox(height: 21,),
    const Icon(Iconsax.profile_circle_copy, size: 20,color: Colors.white),
    const Icon(Iconsax.setting_2_copy, size: 20,color: Colors.white),
  ];

  final List<String> titles = ["Home", "Services", "" ,"Account", "Settings"];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: Constants.BORDER_RADIUS_25,
          child: BottomNavigationBar(
            backgroundColor: Theme.of(context).colorScheme.onPrimary,
            currentIndex: 0,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Theme.of(context).colorScheme.tertiary,
            unselectedItemColor: Theme.of(context).colorScheme.tertiary,
            items: List.generate(navBar.length, (index) {
              return BottomNavigationBarItem(
                icon: navBar[index],
                activeIcon: Container(
                  margin: EdgeInsets.zero,
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    borderRadius: Constants.BORDER_RADIUS_15,
                    color: index == 2 ? Colors.transparent : Theme.of(context).colorScheme.primary.withAlpha(200),
                  ),
                  child: activeNavBar[index],
                ),

                label: titles[index],
              );
            }),
            onTap: (index) {
                // Provider.of<NavBarController>(context, listen: false).setCurrentPage(index);
            },
          ),
        ),
      ],
    );
  }
}
