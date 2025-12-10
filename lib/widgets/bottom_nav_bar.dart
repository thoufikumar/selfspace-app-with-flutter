// import 'package:flutter/material.dart';

// class BottomNavBar extends StatelessWidget {
//   const BottomNavBar({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         color: Color(0xFF191937), // Same as Scaffold background
//         border: Border(top: BorderSide(color: Colors.white10, width: 0.5)),
//       ),
//       height: 70, // Adjust height as needed
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: const [
//           _NavBarItem(icon: Icons.home, label: "Home", isSelected: true),
//           _NavBarItem(icon: Icons.nightlight_round, label: "Sleep"),
//           _NavBarItem(icon: Icons.self_improvement, label: "Meditation"),
//           _NavBarItem(icon: Icons.book, label: "Blog"),
//           _NavBarItem(icon: Icons.person, label: "Profile"),
//         ],
//       ),
//     );
//   }
// }

// class _NavBarItem extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final bool isSelected;

//   const _NavBarItem({
//     Key? key,
//     required this.icon,
//     required this.label,
//     this.isSelected = false,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         // Handle navigation item tap
//         print("Tapped $label");
//       },
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             icon,
//             color: isSelected ? Colors.white : Colors.white54,
//             size: 24,
//           ),
//           const SizedBox(height: 4),
//           Text(
//             label,
//             style: TextStyle(
//               color: isSelected ? Colors.white : Colors.white54,
//               fontSize: 12,
//               fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }