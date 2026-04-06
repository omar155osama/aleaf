import 'package:aleaf/features/home/presentation/view/widgets/custom_book_rating.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AnimalDetailsCard extends StatelessWidget {
  const AnimalDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(30),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        borderRadius: BorderRadius.circular(18),
        color: Colors.white,
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.asset(
              "assets/cat.jpg",
              height: 150,
              width: MediaQuery.of(context).size.width * .35,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              children: [
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      "Cheero",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Spacer(flex: 1),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        FontAwesomeIcons.solidHeart,
                        size: 25,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(width: 8),
                  ],
                ),
                CustomBookRating(),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      FontAwesomeIcons.solidCircle,
                      color: const Color.fromARGB(255, 138, 138, 138),
                      size: 6,
                    ),
                    const SizedBox(width: 4),
                    Text("Male"),
                    const SizedBox(width: 4),
                    Icon(
                      FontAwesomeIcons.solidCircle,
                      color: const Color.fromARGB(255, 138, 138, 138),
                      size: 6,
                    ),
                    const SizedBox(width: 4),
                    Text("5 Months"),
                    const SizedBox(width: 4),
                    Icon(
                      FontAwesomeIcons.solidCircle,
                      color: const Color.fromARGB(255, 138, 138, 138),
                      size: 6,
                    ),
                    const SizedBox(width: 4),
                    Text("Brown"),
                  ],
                ),
                const SizedBox(height: 8),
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
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
