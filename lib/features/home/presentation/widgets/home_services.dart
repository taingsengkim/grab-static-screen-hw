import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:grab/app/theme/grab_colors.dart';

class HomeServices extends StatefulWidget {
  const HomeServices({super.key});

  @override
  State<HomeServices> createState() => _HomeServicesState();
}

class _HomeServicesState extends State<HomeServices> {
  final _controller = ScrollController();

  // A horizontal grid places both entries in each column before the next pair.
  static const _items = [
    ('Food', Icons.lunch_dining_rounded, Color(0xFFFFE9D2), Color(0xFF9B4119)),
    (
      'Tuk-tuk',
      Icons.electric_rickshaw_rounded,
      Color(0xFFD5EEE7),
      Color(0xFF176655),
    ),
    ('Parcel', Icons.inventory_2_rounded, Color(0xFFFFEFCE), Color(0xFF8A5913)),
    ('Shops', Icons.storefront_rounded, Color(0xFFFCE3E7), Color(0xFF9D3457)),
    (
      'Market',
      Icons.shopping_basket_rounded,
      GrabColors.mint,
      Color(0xFF1F693C),
    ),
    ('Coffee', Icons.coffee_rounded, Color(0xFFF4E7DA), Color(0xFF795139)),
    ('Car', Icons.local_taxi_rounded, Color(0xFFDCECF7), Color(0xFF285D82)),
    ('Reserve', Icons.date_range_rounded, Color(0xFFFCE7DB), Color(0xFFA24827)),
    ('Bike', Icons.two_wheeler_rounded, Color(0xFFE9E3F9), Color(0xFF65519A)),
    (
      'Pharmacy',
      Icons.local_pharmacy_rounded,
      Color(0xFFE2F0E8),
      Color(0xFF256845),
    ),
    (
      'Transit',
      Icons.directions_bus_filled_rounded,
      Color(0xFFE0EBF8),
      Color(0xFF315C93),
    ),
    (
      'Flowers',
      Icons.local_florist_rounded,
      Color(0xFFF9E2EF),
      Color(0xFF8E4263),
    ),
    (
      'Tickets',
      Icons.confirmation_number_rounded,
      Color(0xFFECE3F9),
      Color(0xFF62448A),
    ),
    (
      'Laundry',
      Icons.local_laundry_service_rounded,
      Color(0xFFDDEFF1),
      Color(0xFF2B6974),
    ),
    (
      'Gifts',
      Icons.card_giftcard_rounded,
      Color(0xFFFCE7DB),
      Color(0xFFA24827),
    ),
    ('Pets', Icons.pets_rounded, Color(0xFFFFEFCE), Color(0xFF8A5913)),
    (
      'Essentials',
      Icons.shopping_bag_rounded,
      GrabColors.mint,
      Color(0xFF1F693C),
    ),
    ('More', Icons.grid_view_rounded, Color(0xFFEAECDD), Color(0xFF50634C)),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final behavior = ScrollConfiguration.of(context);

    return Semantics(
      container: true,
      label: 'Services',
      child: Column(
        children: [
          SizedBox(
            height: 137,
            child: LayoutBuilder(
              builder: (context, constraints) => ScrollConfiguration(
                behavior: behavior.copyWith(
                  scrollbars: false,
                  dragDevices: {
                    ...behavior.dragDevices,
                    PointerDeviceKind.mouse,
                  },
                ),
                child: GridView.builder(
                  controller: _controller,
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: constraints.maxWidth / 5.25,
                  ),
                  itemCount: _items.length,
                  itemBuilder: (context, index) {
                    final (label, icon, background, foreground) = _items[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 19,
                          backgroundColor: background,
                          foregroundColor: foreground,
                          child: Icon(icon, size: 22),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: GrabColors.ink,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          SizedBox(
            height: 8,
            child: Center(
              child: ListenableBuilder(
                listenable: _controller,
                builder: (context, child) {
                  final showSecond =
                      _controller.hasClients &&
                      _controller.position.hasContentDimensions &&
                      _controller.position.extentBefore >
                          _controller.position.extentAfter;

                  return Semantics(
                    container: true,
                    label: 'Services scroll position',
                    value: showSecond ? '2 of 2' : '1 of 2',
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _ScrollMark(active: !showSecond),
                        const SizedBox(width: 4),
                        _ScrollMark(active: showSecond),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScrollMark extends StatelessWidget {
  const _ScrollMark({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOut,
      width: active ? 18 : 4,
      height: 4,
      decoration: BoxDecoration(
        color: active ? GrabColors.ink : const Color(0xFFB1B9B2),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
