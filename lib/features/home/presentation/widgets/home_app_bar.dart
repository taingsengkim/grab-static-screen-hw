import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grab/app/theme/grab_colors.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(58);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      backgroundColor: GrabColors.pine,
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      toolbarHeight: preferredSize.height,
      titleSpacing: 14,
      title: const Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFF367466),
            foregroundColor: Colors.white,
            child: Icon(
              Icons.qr_code_scanner_rounded,
              size: 21,
              semanticLabel: 'QR scanner',
            ),
          ),
          SizedBox(width: 8),
          Expanded(child: _SearchPreview()),
          SizedBox(width: 8),
          CircleAvatar(
            radius: 16,
            backgroundColor: Color(0xFFFFD269),
            foregroundColor: GrabColors.pine,
            child: Icon(
              Icons.stars_rounded,
              size: 20,
              semanticLabel: 'Rewards',
            ),
          ),
          SizedBox(width: 7),
          CircleAvatar(
            radius: 18,
            backgroundColor: GrabColors.lime,
            foregroundColor: GrabColors.pine,
            child: Icon(
              Icons.person_outline_rounded,
              size: 21,
              semanticLabel: 'Profile',
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchPreview extends StatelessWidget {
  const _SearchPreview();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(11)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          children: [
            Icon(Icons.search_rounded, color: GrabColors.pine, size: 20),
            SizedBox(width: 6),
            Expanded(
              child: Text(
                'Search places',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: GrabColors.muted, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
