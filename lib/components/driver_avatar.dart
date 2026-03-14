import 'package:flutter/material.dart';
import '../models/driver.dart';

class DriverAvatar extends StatelessWidget {
  final Driver driver;
  final bool isSelected;

  const DriverAvatar({
    Key? key,
    required this.driver,
    required this.isSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: isSelected ? 1.2 : 1.0,
      duration: const Duration(milliseconds: 200),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: isSelected ? Colors.white : Colors.transparent,
                width: 2,
              ),
              boxShadow: const [
                BoxShadow(color: Colors.black45, blurRadius: 4, offset: Offset(0, 2))
              ],
            ),
            child: Center(
              child: Image.asset(driver.avatar),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.grey[850],
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(4),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'P${driver.position}',
                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 4),
                Icon(
                  driver.position <= 2 ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                  color: driver.position <= 2 ? Colors.green : Colors.red,
                  size: 14,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
