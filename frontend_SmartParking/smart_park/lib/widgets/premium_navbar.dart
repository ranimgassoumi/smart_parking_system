import 'package:flutter/material.dart';

class PremiumNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const PremiumNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    List<IconData> icons = [
      Icons.local_parking,
      Icons.event,
      Icons.dashboard,
      Icons.payment,
      Icons.settings,
    ];

    List<String> labels = [
      "Parking",
      "Reserve",
      "Dashboard",
      "Pay",
      "Settings",
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF060A40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(icons.length, (i) {
          bool active = i == currentIndex;

          return GestureDetector(
            onTap: () => onTap(i),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icons[i],
                  color: active ? Colors.blueAccent : Colors.white54,
                  size: active ? 30 : 24,
                ),
                const SizedBox(height: 4),
                Text(
                  labels[i],
                  style: TextStyle(
                    color: active ? Colors.blueAccent : Colors.white54,
                    fontSize: 11,
                    fontWeight: active ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
