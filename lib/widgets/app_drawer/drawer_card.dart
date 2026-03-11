import 'package:flutter/material.dart';

import '../../icons/our_icons.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';

class DrawerCardModel {
  const DrawerCardModel({
    required this.indexLabel,
    required this.iconData,
    required this.title,
    required this.orderCode,
    required this.location,
    required this.recipient,
  });

  final int indexLabel;
  final IconData iconData;
  final String title;
  final String orderCode;
  final String location;
  final String recipient;
}

class DrawerCard extends StatelessWidget {
  const DrawerCard({super.key, required this.card});

  final DrawerCardModel card;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 386,
      height: 144,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.panelWhite,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        boxShadow: const [
          BoxShadow(
            color: AppColors.panelShadow,
            offset: Offset(0, 2),
            blurRadius: 48,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: AppColors.drawerBlue,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  '${card.indexLabel}',
                  style: AppTextStyles.tagNumber,
                ),
              ),
              const SizedBox(width: AppSpacing.xl),
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.iconTileBackground,
                  borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
                ),
                alignment: Alignment.center,
                child: Icon(
                  card.iconData,
                  size: 32,
                  color: AppColors.drawerBlue,
                ),
              ),
              const SizedBox(width: 12),
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(card.title, style: AppTextStyles.cardTitle),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Order: #${card.orderCode}',
                      style: AppTextStyles.cardSubtitle,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              const Icon(
                OurIcons.location,
                size: 14,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(card.location, style: AppTextStyles.cardMeta),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              const Icon(
                OurIcons.person,
                size: 14,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: AppSpacing.sm),
              RichText(
                text: TextSpan(
                  children: [
                    const TextSpan(
                      text: 'Delivery To: ',
                      style: AppTextStyles.cardMeta,
                    ),
                    TextSpan(
                      text: card.recipient,
                      style: AppTextStyles.cardMetaStrong,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
