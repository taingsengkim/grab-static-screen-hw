import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:grab/app/theme/grab_colors.dart';

import 'home_discovery.dart';

const _photoAspectRatio = 1.95;

class HomeRequestCarousel extends StatefulWidget {
  const HomeRequestCarousel({super.key});

  @override
  State<HomeRequestCarousel> createState() => _HomeRequestCarouselState();
}

class _HomeRequestCarouselState extends State<HomeRequestCarousel> {
  static const _viewportFraction = 0.89;
  static const _gap = 10.0;
  static const _offers = [
    (
      heading: 'Request Now',
      file: 'riverside.jpg',
      label: 'CITY RIDES',
      title: 'Riverside\nby tuk-tuk',
      caption: 'Take the scenic route along the river',
    ),
    (
      heading: 'Order Now',
      file: 'airport-transfer.jpg',
      label: 'AIRPORT RIDES',
      title: 'An easy ride\nto the airport',
      caption: 'Reserve a ride for your next flight',
    ),
  ];

  final _controller = PageController(viewportFraction: _viewportFraction);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showNextOffer() {
    if (!_controller.hasClients) return;

    final position = _controller.position;
    final isLastPage = (_controller.page ?? 0).round() == _offers.length - 1;
    _controller.animateTo(
      isLastPage ? position.minScrollExtent : position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final behavior = ScrollConfiguration.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final photoWidth = constraints.maxWidth * _viewportFraction - _gap;
        final headingHeight = MediaQuery.textScalerOf(context)
            .scale(19)
            .clamp(48.0, double.infinity)
            .toDouble();
        final captionHeight = MediaQuery.textScalerOf(context).scale(13) * 3;

        return SizedBox(
          height:
              headingHeight + photoWidth / _photoAspectRatio + captionHeight,
          child: PageView.builder(
            controller: _controller,
            padEnds: false,
            scrollBehavior: behavior.copyWith(
              scrollbars: false,
              dragDevices: {...behavior.dragDevices, PointerDeviceKind.mouse},
            ),
            itemCount: _offers.length,
            itemBuilder: (context, index) {
              final offer = _offers[index];

              return Padding(
                padding: const EdgeInsetsDirectional.only(end: _gap),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: headingHeight,
                      child: Row(
                        children: [
                          Flexible(child: HomeSectionTitle(offer.heading)),
                          IconButton(
                            tooltip: 'Next offer',
                            onPressed: _showNextOffer,
                            icon: const CircleAvatar(
                              radius: 9,
                              backgroundColor: GrabColors.muted,
                              foregroundColor: Colors.white,
                              child: Icon(
                                Icons.chevron_right_rounded,
                                size: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    _RequestPhoto(
                      file: offer.file,
                      label: offer.label,
                      title: offer.title,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      offer.caption,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: GrabColors.muted,
                        fontSize: 13,
                        height: 1.15,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _RequestPhoto extends StatelessWidget {
  const _RequestPhoto({
    required this.file,
    required this.label,
    required this.title,
  });

  final String file;
  final String label;
  final String title;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: _photoAspectRatio,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/home/$file',
              fit: BoxFit.cover,
              excludeFromSemantics: true,
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  stops: [0, 0.48, 0.8],
                  colors: [
                    Color(0xE5173B2E),
                    Color(0xB2173B2E),
                    Color(0x00173B2E),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: 0.58,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: const TextStyle(
                          color: GrabColors.lime,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          height: 1.06,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
