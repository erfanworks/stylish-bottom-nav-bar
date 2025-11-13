// File: lib/View/Widgegt/custom_bottom_nav.dart
import 'package:flutter/material.dart';

class CustomBottomNav extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onTabChanged;

  const CustomBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTabChanged,
  });

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  List<String> buttonTitle = ["Home", "Search", "Setting", "Profile"];
  List<IconData> buttonIcons = [
    Icons.home_outlined,
    Icons.search,
    Icons.settings,
    Icons.person_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: double.maxFinite,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
        color: Colors.white,
      ),
      child: Row(
        children: List.generate(buttonTitle.length, (index) {
          return Expanded(
            child: GestureDetector(
              onTap: () {
                widget.onTabChanged(index); // Callback to MainScreen
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: double.maxFinite,
                  width: 80,
                  decoration: BoxDecoration(
                    color: widget.selectedIndex == index
                        ? Colors.deepPurpleAccent
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        buttonIcons[index],
                        color: widget.selectedIndex == index
                            ? Colors.white
                            : Colors.grey[600],
                      ),
                      SizedBox(width: 5),
                      if (widget.selectedIndex == index)
                        Text(
                          buttonTitle[index],
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
