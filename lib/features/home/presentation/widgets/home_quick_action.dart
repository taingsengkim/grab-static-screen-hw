import 'package:flutter/material.dart';

import 'package:grab/app/theme/grab_colors.dart';

class HomeQuickAction extends StatelessWidget {
  const HomeQuickAction({
    super.key,
    required this.overline,
    required this.title,
    required this.icon,
  });

  final String overline;
  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: GrabColors.line),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  overline,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: GrabColors.muted, fontSize: 10),
                ),
                const SizedBox(height: 3),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: GrabColors.ink,
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 3),
          CircleAvatar(
            radius: 14,
            backgroundColor: GrabColors.mint,
            foregroundColor: GrabColors.pine,
            child: Icon(icon, size: 16),
          ),
        ],
      ),
    );
  }
}
