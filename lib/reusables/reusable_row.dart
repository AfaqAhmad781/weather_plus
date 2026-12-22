import 'package:flutter/material.dart';

class ReusableRow extends StatelessWidget {
  final String day;
  final IconData icon;
  final String rainPercentage;
  final String condition;
  final String maxTemp;
  final String minTemp;
  final bool isLastItem;

  const ReusableRow({
    super.key,
    required this.day,
    required this.icon,
    this.rainPercentage = '',
    required this.condition,
    required this.maxTemp,
    required this.minTemp,
    this.isLastItem = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          child: Row(
            children: [
              SizedBox(
                width: 55,
                child: Text(
                  day,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(
                icon,
                color: Colors.amber,
                size: 22,
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 40,
                child: Text(
                  rainPercentage.isNotEmpty ? '$rainPercentage%' : '',
                  style: const TextStyle(
                    color: Colors.lightBlueAccent,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  condition,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Row(
                children: [
                  Text(
                    '$maxTemp°',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '$minTemp°',
                    style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (!isLastItem)
          Divider(
            color: Colors.white.withOpacity(0.08),
            height: 1,
            indent: 12,
            endIndent: 12,
          ),
      ],
    );
  }
}