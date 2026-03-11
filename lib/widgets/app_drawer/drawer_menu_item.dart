import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';

class DrawerMenuItemModel {
  const DrawerMenuItemModel({
    required this.title,
    required this.iconName,
    required this.actionKey,
    this.badge,
  });

  final String title;
  final String iconName;
  final String actionKey;
  final String? badge;
}

class DrawerMenuItem extends StatelessWidget {
  const DrawerMenuItem({
    super.key,
    required this.item,
    required this.iconData,
    required this.onTap,
    this.isSelected = false,
  });

  final DrawerMenuItemModel item;
  final IconData iconData;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: AppSpacing.iconTile,
                height: AppSpacing.iconTile,
                child: Icon(iconData, size: 20, color: Colors.white),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(item.title, style: AppTextStyles.drawerMenu),
              if (item.badge != null) ...[
                const SizedBox(width: AppSpacing.sm),
                Container(
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    item.badge!,
                    style: AppTextStyles.drawerStatus.copyWith(
                      color: AppColors.drawerBlue,
                      letterSpacing: 0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
