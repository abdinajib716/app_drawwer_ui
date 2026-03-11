import 'package:flutter/material.dart';

import '../../theme/app_spacing.dart';
import 'drawer_menu_item.dart';

typedef DrawerIconResolver = IconData Function(String iconName);

class DrawerSection extends StatelessWidget {
  const DrawerSection({
    super.key,
    required this.primaryItems,
    required this.secondaryItem,
    required this.iconResolver,
    required this.onItemTap,
    required this.selectedActionKey,
  });

  final List<DrawerMenuItemModel> primaryItems;
  final DrawerMenuItemModel secondaryItem;
  final DrawerIconResolver iconResolver;
  final ValueChanged<String> onItemTap;
  final String selectedActionKey;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 114,
      height: 514,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int index = 0; index < primaryItems.length; index++) ...[
            if (index > 0) const SizedBox(height: 30),
            DrawerMenuItem(
              item: primaryItems[index],
              iconData: iconResolver(primaryItems[index].iconName),
              onTap: () => onItemTap(primaryItems[index].actionKey),
              isSelected: selectedActionKey == primaryItems[index].actionKey,
            ),
          ],
          const Spacer(),
          DrawerMenuItem(
            item: secondaryItem,
            iconData: iconResolver(secondaryItem.iconName),
            onTap: () => onItemTap(secondaryItem.actionKey),
            isSelected: selectedActionKey == secondaryItem.actionKey,
          ),
          const SizedBox(height: AppSpacing.xxs),
        ],
      ),
    );
  }
}
