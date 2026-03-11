import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../icons/our_icons.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import 'drawer_card.dart';
import 'drawer_menu_item.dart';
import 'drawer_section.dart';
import 'user_header.dart';

const List<DrawerMenuItemModel> _drawerPrimaryItems = [
  DrawerMenuItemModel(title: 'Inbox', iconName: 'inbox', actionKey: 'inbox'),
  DrawerMenuItemModel(
    title: 'Earnings',
    iconName: 'earnings',
    actionKey: 'earnings',
  ),
  DrawerMenuItemModel(title: 'Shifts', iconName: 'shifts', actionKey: 'shifts'),
  DrawerMenuItemModel(
    title: 'Support',
    iconName: 'support',
    actionKey: 'support',
  ),
  DrawerMenuItemModel(
    title: 'Feedback',
    iconName: 'feedback',
    actionKey: 'feedback',
  ),
  DrawerMenuItemModel(
    title: 'Settings',
    iconName: 'settings',
    actionKey: 'settings',
  ),
];

const DrawerMenuItemModel _drawerLogoutItem = DrawerMenuItemModel(
  title: 'Log out',
  iconName: 'logout',
  actionKey: 'logout',
);

const List<DrawerCardModel> _deliveryCards = [
  DrawerCardModel(
    indexLabel: 1,
    iconData: OurIcons.pizza,
    title: 'Fast Pizza Restaurant',
    orderCode: '21',
    location: '300 Central Park St, New York, NY 10024',
    recipient: 'Nathaneal Down',
  ),
  DrawerCardModel(
    indexLabel: 2,
    iconData: OurIcons.coffee,
    title: 'Flamingo Cafe',
    orderCode: '14',
    location: '221 Center St, New York, NY 10012',
    recipient: 'Fleece Marigold',
  ),
  DrawerCardModel(
    indexLabel: 3,
    iconData: OurIcons.sushi,
    title: 'Black Sushi Restaurant',
    orderCode: '124',
    location: '225 Center St, Northville, NY 12134',
    recipient: 'Jason Response',
  ),
];

class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
    this.selectedActionKey = 'earnings',
    this.isDrawerOpen = true,
    this.onMenuTap,
    this.onHeaderMenuTap,
    this.onBottomTabTap,
  });

  final String selectedActionKey;
  final bool isDrawerOpen;
  final ValueChanged<String>? onMenuTap;
  final VoidCallback? onHeaderMenuTap;
  final ValueChanged<String>? onBottomTabTap;

  @override
  Widget build(BuildContext context) {
    final panelLeft = isDrawerOpen ? 200.0 : 0.0;
    final panelTop = isDrawerOpen ? 48.0 : 0.0;
    final panelHeight = isDrawerOpen ? 800.0 : 896.0;
    final panelRadius = isDrawerOpen ? AppSpacing.panelRadius : 0.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        return ColoredBox(
          color: AppColors.drawerBlue,
          child: Center(
            child: FittedBox(
              fit: isDrawerOpen ? BoxFit.contain : BoxFit.cover,
              child: SizedBox(
                width: 414,
                height: 896,
                child: ClipRect(
                  child: Stack(
                    clipBehavior: Clip.hardEdge,
                    children: [
                      const Positioned(
                        left: 34,
                        top: 100,
                        child: UserHeader(
                          name: 'Dominic Ement',
                          status: 'Online',
                        ),
                      ),
                      Positioned(
                        left: 34,
                        top: 282,
                        child: DrawerSection(
                          primaryItems: _drawerPrimaryItems,
                          secondaryItem: _drawerLogoutItem,
                          iconResolver: _resolveDrawerIcon,
                          selectedActionKey: selectedActionKey,
                          onItemTap: (actionKey) => onMenuTap?.call(actionKey),
                        ),
                      ),
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 260),
                        curve: Curves.easeOutCubic,
                        left: panelLeft,
                        top: panelTop,
                        child: _RightPanel(
                          height: panelHeight,
                          radius: panelRadius,
                          onHeaderMenuTap: onHeaderMenuTap,
                          onBottomTabTap: onBottomTabTap,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _RightPanel extends StatelessWidget {
  const _RightPanel({
    required this.height,
    required this.radius,
    this.onHeaderMenuTap,
    this.onBottomTabTap,
  });

  final double height;
  final double radius;
  final VoidCallback? onHeaderMenuTap;
  final ValueChanged<String>? onBottomTabTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 414,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.panelWhite,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: const [
          BoxShadow(
            color: AppColors.panelShadow,
            offset: Offset(0, 2),
            blurRadius: 48,
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 97,
              child: SizedBox(
                width: 414,
                height: (height - 97).clamp(0, 900),
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    color: AppColors.mapPlaceholder,
                    image: DecorationImage(
                      image: AssetImage('assets/images/map_background.png'),
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                  child: Stack(
                    children: const [
                      Positioned(
                        left: 150,
                        top: 38,
                        child: SizedBox(
                          width: 128,
                          height: 260,
                          child: CustomPaint(painter: _RoutePathPainter()),
                        ),
                      ),
                      Positioned(left: 235, top: 24, child: _MapActiveMarker()),
                      Positioned(
                        left: 262,
                        top: 181,
                        child: _MapWaypointMarker(),
                      ),
                      Positioned(left: 146, top: 280, child: _MapRiderMarker()),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 14,
              top: 48,
              child: SizedBox(
                width: 237,
                height: 19,
                child: Row(
                  children: [
                    InkResponse(
                      onTap: onHeaderMenuTap,
                      radius: 20,
                      child: const Icon(
                        OurIcons.menu,
                        size: 24,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    const Text('Deliveries', style: AppTextStyles.panelHeader),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 14,
              top: 431,
              child: SizedBox(
                width: 386,
                child: Column(
                  children: [
                    DrawerCard(card: _deliveryCards[0]),
                    const SizedBox(height: 16),
                    DrawerCard(card: _deliveryCards[1]),
                    const SizedBox(height: 16),
                    DrawerCard(card: _deliveryCards[2]),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: height - 68,
              child: _BottomTabBar(onTabTap: onBottomTabTap),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomTabBar extends StatelessWidget {
  const _BottomTabBar({this.onTabTap});

  final ValueChanged<String>? onTabTap;

  @override
  Widget build(BuildContext context) {
    Widget item({
      required String keyName,
      required IconData icon,
      required Color color,
      required double left,
    }) {
      return Positioned(
        left: left,
        top: 24,
        child: InkResponse(
          onTap: () => onTabTap?.call(keyName),
          radius: 20,
          child: Icon(icon, size: 24, color: color),
        ),
      );
    }

    return Container(
      width: 414,
      height: 68,
      decoration: const BoxDecoration(
        color: AppColors.panelWhite,
        boxShadow: [
          BoxShadow(
            color: AppColors.panelShadow,
            offset: Offset(0, 2),
            blurRadius: 48,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Stack(
        children: [
          item(
            keyName: 'deliveries',
            icon: OurIcons.delivery,
            color: AppColors.drawerBlue,
            left: 42,
          ),
          item(
            keyName: 'wallet',
            icon: OurIcons.wallet,
            color: AppColors.tabIconInactive,
            left: 148,
          ),
          item(
            keyName: 'orders',
            icon: OurIcons.orders,
            color: AppColors.tabIconInactive,
            left: 250,
          ),
          item(
            keyName: 'more',
            icon: OurIcons.more,
            color: AppColors.tabIconInactive,
            left: 350,
          ),
        ],
      ),
    );
  }
}

class _MapActiveMarker extends StatelessWidget {
  const _MapActiveMarker();

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -0.12,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.panelWhite,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.drawerBlue, width: 2),
        ),
        alignment: Alignment.center,
        child: Transform.rotate(
          angle: 0.12,
          child: const Icon(
            OurIcons.route,
            size: 16,
            color: AppColors.drawerBlue,
          ),
        ),
      ),
    );
  }
}

class _MapWaypointMarker extends StatelessWidget {
  const _MapWaypointMarker();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: const BoxDecoration(
        color: AppColors.drawerBlue,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: const Icon(OurIcons.target, size: 16, color: Colors.white),
    );
  }
}

class _MapRiderMarker extends StatelessWidget {
  const _MapRiderMarker();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 34,
      height: 34,
      child: SvgPicture.asset(
        'assets/images/map_rider.svg',
        fit: BoxFit.contain,
      ),
    );
  }
}

class _RoutePathPainter extends CustomPainter {
  const _RoutePathPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.drawerBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width * 0.66, size.height * 0.02)
      ..lineTo(size.width * 0.82, size.height * 0.32)
      ..lineTo(size.width * 0.44, size.height * 0.42)
      ..lineTo(size.width * 0.55, size.height * 0.67)
      ..lineTo(size.width * 0.18, size.height * 0.97);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

IconData _resolveDrawerIcon(String iconName) {
  switch (iconName) {
    case 'inbox':
      return OurIcons.inbox;
    case 'earnings':
      return OurIcons.earnings;
    case 'shifts':
      return OurIcons.shifts;
    case 'support':
      return OurIcons.support;
    case 'feedback':
      return OurIcons.feedback;
    case 'settings':
      return OurIcons.settings;
    case 'logout':
      return OurIcons.logout;
    default:
      // TODO: map icon name to correct OurIcons entry if Figma naming changes.
      return OurIcons.unknown;
  }
}
