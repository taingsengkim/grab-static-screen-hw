import 'package:flutter/material.dart';
import 'package:grab/app/theme/grab_colors.dart';

class HomeCartButton extends StatelessWidget {
  const HomeCartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.small(
      tooltip: 'Cart',
      backgroundColor: Colors.white,
      foregroundColor: GrabColors.pine,
      elevation: 3,
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        constraints: const BoxConstraints(maxWidth: 480),
        builder: (context) => const SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Your cart',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 8),
                Text('Your cart is empty.'),
              ],
            ),
          ),
        ),
      ),
      child: const Icon(Icons.shopping_bag_outlined),
    );
  }
}
