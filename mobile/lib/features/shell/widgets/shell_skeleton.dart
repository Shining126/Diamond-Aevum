import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/skeleton.dart';

/// Outline of the Home page, shown while the saved data is being read.
/// It never shows an amount, so a slow start cannot look like an empty account.
class ShellSkeleton extends StatelessWidget {
  const ShellSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PremiumBackdrop(
        child: SafeArea(
          bottom: false,
          child: Stack(
            children: <Widget>[
              ListView(
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 124),
                children: const <Widget>[
                  SkeletonShimmer(child: _HomeOutline()),
                ],
              ),
              // iOS draws its own tab bar.
              if (defaultTargetPlatform != TargetPlatform.iOS)
                const Align(
                  alignment: Alignment.bottomCenter,
                  child: SafeArea(
                    top: false,
                    minimum: EdgeInsets.fromLTRB(16, 0, 16, 14),
                    child: SkeletonShimmer(
                      child: SkeletonBlock(
                        width: double.infinity,
                        height: 67,
                        radius: 34,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeOutline extends StatelessWidget {
  const _HomeOutline();

  @override
  Widget build(BuildContext context) => const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              SkeletonBlock(width: 36, height: 36, radius: 10),
              SkeletonBlock(width: 36, height: 36, radius: 18),
            ],
          ),
          SizedBox(height: 26),
          SkeletonBlock(width: 130, height: 10, radius: 5),
          SizedBox(height: 14),
          SkeletonBlock(width: 190, height: 26),
          SizedBox(height: 24),
          SkeletonBlock(width: double.infinity, height: 240, radius: 22),
          SizedBox(height: 30),
          SkeletonBlock(width: 140, height: 10, radius: 5),
          SizedBox(height: 15),
          SkeletonBlock(width: double.infinity, height: 50, radius: 22),
          SizedBox(height: 30),
          SkeletonBlock(width: 170, height: 10, radius: 5),
          SizedBox(height: 15),
          SkeletonBlock(width: double.infinity, height: 76, radius: 22),
        ],
      );
}
