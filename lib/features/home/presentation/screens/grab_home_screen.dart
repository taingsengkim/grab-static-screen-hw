import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:flutter/services.dart';

import '../widgets/home_app_bar.dart';
import '../widgets/home_bottom_bar.dart';
import '../widgets/home_cart_button.dart';
import '../widgets/home_discovery.dart';
import '../widgets/home_quick_action.dart';
import '../widgets/home_request_carousel.dart';
import '../widgets/home_services.dart';

class GrabHomeScreen extends StatefulWidget {
  const GrabHomeScreen({super.key});

  @override
  State<GrabHomeScreen> createState() => _GrabHomeScreenState();
}

class _GrabHomeScreenState extends State<GrabHomeScreen> {
  static const _slideDuration = Duration(milliseconds: 220);
  static const _slideCurve = Curves.easeOutCubic;
  static const _cartMargin = 16.0;

  bool _showBars = true;

  bool _onUserScroll(UserScrollNotification notification) {
    if (notification.depth != 0 ||
        notification.metrics.axis != Axis.vertical ||
        notification.direction == ScrollDirection.idle) {
      return false;
    }

    final showBars = notification.direction == ScrollDirection.forward;
    if (showBars != _showBars) {
      setState(() => _showBars = showBars);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    const appBar = HomeAppBar();
    final safeInsets = MediaQuery.paddingOf(context);
    final appBarHeight = appBar.preferredSize.height;
    const bottomBarHeight = HomeBottomBar.height;

    return ColoredBox(
      color: const Color(0xFFE4E9E3),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Scaffold(
            body: AnnotatedRegion<SystemUiOverlayStyle>(
              value: SystemUiOverlayStyle.dark,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  SafeArea(
                    bottom: false,
                    child: NotificationListener<UserScrollNotification>(
                      onNotification: _onUserScroll,
                      child: _HomeFeed(
                        padding: EdgeInsets.fromLTRB(
                          14,
                          appBarHeight + 14,
                          14,
                          bottomBarHeight + safeInsets.bottom + 64,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: appBarHeight + safeInsets.top,
                    child: _buildSlidingBar(
                      hiddenOffset: const Offset(0, -1),
                      child: appBar,
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: _buildSlidingBar(
                      hiddenOffset: const Offset(0, 1),
                      child: const HomeBottomBar(),
                    ),
                  ),
                  AnimatedPositioned(
                    duration: _slideDuration,
                    curve: _slideCurve,
                    right: _cartMargin,
                    bottom:
                        safeInsets.bottom +
                        _cartMargin +
                        (_showBars ? bottomBarHeight : 0),
                    child: const HomeCartButton(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSlidingBar({
    required Offset hiddenOffset,
    required Widget child,
  }) {
    return AnimatedSlide(
      offset: _showBars ? Offset.zero : hiddenOffset,
      duration: _slideDuration,
      curve: _slideCurve,
      child: ExcludeSemantics(
        excluding: !_showBars,
        child: IgnorePointer(ignoring: !_showBars, child: child),
      ),
    );
  }
}

class _HomeFeed extends StatelessWidget {
  const _HomeFeed({required this.padding});

  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: padding,
      children: const [
        HomeServices(),
        SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: HomeQuickAction(
                overline: 'Payments',
                title: 'Scan to pay',
                icon: Icons.qr_code_rounded,
              ),
            ),
            SizedBox(width: 9),
            Expanded(
              child: HomeQuickAction(
                overline: 'Plan ahead',
                title: 'Airport ride',
                icon: Icons.event_available_outlined,
              ),
            ),
          ],
        ),
        SizedBox(height: 21),
        HomeRequestCarousel(),
        SizedBox(height: 14),
        HomeSectionTitle('Nearby picks'),
        SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: HomeFoodCard(
                file: 'river-prawns.jpg',
                title: 'Grilled river prawns',
                category: 'Local kitchens',
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: HomeFoodCard(
                file: 'pandan-coconut.jpg',
                title: 'Pandan coconut cooler',
                category: 'Drinks',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
