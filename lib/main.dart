import 'package:flutter/material.dart';

import 'theme/app_colors.dart';
import 'widgets/app_drawer/app_drawer.dart';

void main() {
  runApp(const DrawerDemoApp());
}

class DrawerDemoApp extends StatelessWidget {
  const DrawerDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Drawer Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.drawerBlue,
        useMaterial3: true,
      ),
      home: const DrawerNavigationTestScreen(),
    );
  }
}

class DrawerNavigationTestScreen extends StatefulWidget {
  const DrawerNavigationTestScreen({super.key});

  @override
  State<DrawerNavigationTestScreen> createState() =>
      _DrawerNavigationTestScreenState();
}

class _DrawerNavigationTestScreenState
    extends State<DrawerNavigationTestScreen> {
  String _selectedActionKey = 'earnings';
  bool _isDrawerOpen = false;
  double _dragDeltaX = 0;

  void _handleMenuTap(String actionKey) {
    if (actionKey == 'logout') {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Log out tapped')));
      return;
    }

    setState(() => _selectedActionKey = actionKey);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DrawerDestinationPage(routeKey: actionKey),
      ),
    );
  }

  void _handleBottomTabTap(String tabKey) {
    setState(() => _isDrawerOpen = false);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Bottom tab: $tabKey')));
  }

  void _toggleDrawer() {
    setState(() => _isDrawerOpen = !_isDrawerOpen);
  }

  void _onHorizontalDragStart(DragStartDetails details) {
    _dragDeltaX = 0;
  }

  void _onHorizontalDragUpdate(DragUpdateDetails details) {
    if (!_isDrawerOpen) return;
    _dragDeltaX += details.delta.dx;

    if (_isDrawerOpen && _dragDeltaX < -80) {
      setState(() => _isDrawerOpen = false);
      _dragDeltaX = 0;
    }
  }

  void _onHorizontalDragEnd(DragEndDetails details) {
    if (!_isDrawerOpen) return;
    final velocity = details.primaryVelocity ?? 0;
    if (_isDrawerOpen && velocity < -500) {
      setState(() => _isDrawerOpen = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onHorizontalDragStart: _onHorizontalDragStart,
        onHorizontalDragUpdate: _onHorizontalDragUpdate,
        onHorizontalDragEnd: _onHorizontalDragEnd,
        child: AppDrawer(
          selectedActionKey: _selectedActionKey,
          isDrawerOpen: _isDrawerOpen,
          onMenuTap: _handleMenuTap,
          onHeaderMenuTap: _toggleDrawer,
          onBottomTabTap: _handleBottomTabTap,
        ),
      ),
    );
  }
}

class DrawerDestinationPage extends StatelessWidget {
  const DrawerDestinationPage({super.key, required this.routeKey});

  final String routeKey;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(routeKey.toUpperCase())),
      body: Center(child: Text('Sample destination for "$routeKey"')),
    );
  }
}
