import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class URideLogo extends StatelessWidget {
  final double fontSize;
  final bool showTagline;

  const URideLogo({
    super.key,
    this.fontSize = 36,
    this.showTagline = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w900,
              color: AppColors.primaryNavy,
              letterSpacing: -0.8,
              height: 1.0,
            ),
            children: [
              const TextSpan(text: 'U'),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Icon(
                    Icons.directions_bus_rounded,
                    size: fontSize * 0.72,
                    color: AppColors.primaryNavy,
                  ),
                ),
              ),
              const TextSpan(text: 'Ride'),
            ],
          ),
        ),
        if (showTagline) ...[
          const SizedBox(height: 6),
          const Text(
            'Your School. Your Route. U-Ride',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryNavy,
            ),
          ),
        ],
      ],
    );
  }
}

class URideShuttleGraphic extends StatelessWidget {
  final double height;

  const URideShuttleGraphic({
    super.key,
    this.height = 140,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/uride_van.png',
      height: height,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: height,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryNavy.withValues(alpha: 0.14),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.airport_shuttle_rounded,
                  size: 32,
                  color: AppColors.primaryNavy,
                ),
              ),
              const SizedBox(width: 14),
              const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'URide Student Shuttle',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryNavy,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Manila Campus Routes',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}