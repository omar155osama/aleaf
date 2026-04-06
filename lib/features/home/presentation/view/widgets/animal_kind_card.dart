import 'package:aleaf/core/utlis/constant.dart';
import 'package:flutter/material.dart';

class AnimalKindCard extends StatelessWidget {
  const AnimalKindCard({
    super.key,
    required this.icon,
    required this.isSelected,
    required this.label,
  });
  final IconData icon;
  final bool isSelected;
  final String label;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: isSelected ? kSeconderyColor : Colors.white,
          boxShadow: [
            BoxShadow(
              color:
                  isSelected
                      ? kSeconderyColor.withAlpha(30)
                      : Colors.black.withAlpha(30),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),
            Icon(
              icon,
              size: 35,
              color: isSelected ? Colors.white : Colors.black,
            ),
            const SizedBox(height: 10),
            Text(
              label,
              style: TextStyle(color: isSelected ? Colors.white : Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
