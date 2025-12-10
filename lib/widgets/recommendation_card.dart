import 'package:flutter/material.dart';

class RecommendationCard extends StatelessWidget {
  final String category;
  final String title;
  final String? description;
  final String? duration;
  final IconData? icon;
  final Color cardColor;
  final Color iconBgColor;
  final String? imageAsset; // For small decorative image

  const RecommendationCard({
    Key? key,
    required this.category,
    required this.title,
    this.description,
    this.duration,
    this.icon,
    required this.cardColor,
    required this.iconBgColor,
    this.imageAsset,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                category,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (imageAsset != null)
                Image.asset(
                  imageAsset!,
                  height: 30, // Adjust size as needed
                  width: 30,
                  fit: BoxFit.contain,
                ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 3, // Allow title to take multiple lines
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (description != null) ...[
            const SizedBox(height: 4),
            Text(
              description!,
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 11,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (duration != null)
                Text(
                  duration!,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              if (icon != null)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: Colors.white, size: 20),
                ),
            ],
          ),
        ],
      ),
    );
  }
}