import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stadion_go_app/navigation/app_tabs.dart';
import 'package:stadion_go_app/screens/home/home_screen.dart';
import 'package:stadion_go_app/screens/order/order_screen.dart';
import 'package:stadion_go_app/screens/profile/profile_screen.dart';
import 'package:stadion_go_app/screens/store/store_screen.dart';

// ======================================================
// NAVIGATION COLORS & SETTINGS
// ======================================================

abstract final class _NavTokens {
  static const Color green = Color(0xFF00C853);
  static const Color greenDark = Color(0xFF00A843);

  static const Color barColor = Colors.white;

  static const Color activeBackground = Color(0xFFE9F9EE);
  static const Color inactiveColor = Color(0xFF929C97);
  static const Color border = Color(0xFFEDF1EE);
  // static const Color border = Color(0xFF2BB64E);

  static const Duration animation = Duration(milliseconds: 300);
  static const Curve curve = Curves.easeOutCubic;

  static const EdgeInsets margin = EdgeInsets.fromLTRB(16, 0, 16, 10);
}

// ======================================================
// NAVIGATION DESTINATION
// ======================================================

class NavDestination {
  final String asset;
  final String label;
  final Widget page;

  const NavDestination({
    required this.asset,
    required this.label,
    required this.page,
  });
}

// ======================================================
// MAIN NAVIGATION
// ======================================================

class MainNavigation extends StatefulWidget {
  final int initialIndex;

  const MainNavigation({super.key, this.initialIndex = 0});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    AppTabs.index.value = widget.initialIndex;
    AppTabs.index.addListener(_syncTab);
  }

  void _syncTab() {
    if (!mounted || _currentIndex == AppTabs.index.value) return;
    setState(() => _currentIndex = AppTabs.index.value);
  }

  @override
  void dispose() {
    AppTabs.index.removeListener(_syncTab);
    super.dispose();
  }

  static const List<NavDestination> _destinations = [
    NavDestination(
      asset: 'assets/images/home.png',
      label: 'Asosiy',
      page: HomeScreen(),
    ),
    NavDestination(
      asset: 'assets/images/order.png',
      label: 'Buyurtma',
      page: OrderScreen(),
    ),
    NavDestination(
      asset: 'assets/images/store.png',
      label: 'Do‘kon',
      page: StoreScreen(),
    ),
    NavDestination(
      asset: 'assets/images/profile.png',
      label: 'Profil',
      page: ProfileScreen(),
    ),
  ];

  void _onSelected(int index) {
    if (_currentIndex == index) return;

    HapticFeedback.lightImpact();

    setState(() {
      _currentIndex = index;
    });
    AppTabs.index.value = index;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [for (final destination in _destinations) destination.page],
      ),
      bottomNavigationBar: AppBottomNavBar(
        destinations: _destinations,
        currentIndex: _currentIndex,
        onSelected: _onSelected,
      ),
    );
  }
}

// ======================================================
// PREMIUM BOTTOM NAVIGATION BAR
// ======================================================

class AppBottomNavBar extends StatelessWidget {
  final List<NavDestination> destinations;
  final int currentIndex;
  final ValueChanged<int> onSelected;

  const AppBottomNavBar({
    super.key,
    required this.destinations,
    required this.currentIndex,
    required this.onSelected,
  }) : assert(destinations.length >= 2);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: _NavTokens.margin,
        child: Container(
          height: 76,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _NavTokens.barColor,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: _NavTokens.border, width: 1),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF183A27).withAlpha(18),
                blurRadius: 28,
                spreadRadius: 0,
                offset: const Offset(0, 8),
              ),
              BoxShadow(
                color: Colors.black.withAlpha(5),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              for (int i = 0; i < destinations.length; i++)
                Expanded(
                  child: _NavButton(
                    destination: destinations[i],
                    selected: currentIndex == i,
                    onTap: () => onSelected(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================
// NAVIGATION BUTTON
// ======================================================

class _NavButton extends StatelessWidget {
  final NavDestination destination;
  final bool selected;
  final VoidCallback onTap;

  const _NavButton({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: destination.label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          splashColor: _NavTokens.green.withAlpha(15),
          highlightColor: _NavTokens.green.withAlpha(8),
          child: AnimatedContainer(
            duration: _NavTokens.animation,
            curve: _NavTokens.curve,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: selected
                  ? _NavTokens.activeBackground
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(19),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                // ICON
                AnimatedScale(
                  scale: selected ? 1.08 : 1,
                  duration: _NavTokens.animation,
                  curve: Curves.easeOutBack,
                  child: AnimatedOpacity(
                    duration: _NavTokens.animation,
                    opacity: selected ? 1 : 0.65,
                    child: Image.asset(
                      destination.asset,
                      width: 26,
                      height: 26,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                    ),
                  ),
                ),

                const SizedBox(height: 4),

                // LABEL
                AnimatedDefaultTextStyle(
                  duration: _NavTokens.animation,
                  curve: _NavTokens.curve,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected
                        ? _NavTokens.greenDark
                        : _NavTokens.inactiveColor,
                    letterSpacing: 0.1,
                  ),
                  child: Text(
                    destination.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
