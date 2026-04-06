import 'package:aleaf/features/home/presentation/view/widgets/animal_details_card.dart';
import 'package:aleaf/features/home/presentation/view/widgets/animal_kind_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(width: 50),
                    Column(
                      children: [
                        Text(
                          "Location",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              FontAwesomeIcons.locationDot,
                              size: 16,
                              color: Colors.grey,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Siem Reap, Cambodia",

                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                    CircleAvatar(
                      backgroundImage: AssetImage("assets/avatar.jpg"),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 32),
                child: SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 20,
                    itemBuilder: (context, n) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: AnimalKindCard(
                          icon: FontAwesomeIcons.cat,
                          isSelected: true,
                          label: 'Cat',
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            SliverList.builder(
              itemCount: 20,
              itemBuilder: (context, n) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: AnimalDetailsCard(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
