/*import 'package:flutter/material.dart';
import '../theme/app_colors.dart';


class RoundedButton extends StatelessWidget {
final String label;
final bool filled;
final VoidCallback onTap;


const RoundedButton({
super.key,
required this.label,
required this.filled,
required this.onTap,
});


@override
Widget build(BuildContext context) {
return ElevatedButton(
onPressed: onTap,
style: ElevatedButton.styleFrom(
backgroundColor: filled ? AppColors.dark : Colors.white,
foregroundColor: filled ? Colors.white : AppColors.dark,
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(30),
),
padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 14),
),
child: Text(label, style: const TextStyle(fontSize: 16)),
);
}
}*/