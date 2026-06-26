import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:bon/generated/app_asset.dart';
import 'package:flutter/material.dart';

class SecurityFeatureItem extends StatelessWidget {
  final String text;

  const SecurityFeatureItem({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Shield Icon with grayscale filter
        ColorFiltered(
          colorFilter: const ColorFilter.matrix(<double>[
            0.2126,
            0.7152,
            0.0722,
            0,
            0,
            0.2126,
            0.7152,
            0.0722,
            0,
            0,
            0.2126,
            0.7152,
            0.0722,
            0,
            0,
            0,
            0,
            0,
            1,
            0,
          ]),
          child: Image.asset(
            AppAsset.imagesImage1845,
            width: AppSpacing.securityShieldSize,
            height: AppSpacing.securityShieldSize,
          ),
        ),

        const SizedBox(height: 8),

        // Feature Text
        Text(
          text,
          textAlign: TextAlign.center,
          style: AppTextStyles.securityFeature,
        ),
      ],
    );
  }
}
