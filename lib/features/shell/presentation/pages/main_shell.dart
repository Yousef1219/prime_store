import 'package:flutter/material.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_text.dart';
import '../../../account/presentation/pages/account_page.dart';
import '../../../catalog/presentation/pages/browse_page.dart';
import '../../../catalog/presentation/pages/home_page.dart';
import '../../../favorites/presentation/pages/saved_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index = widget.initialIndex;

  static const _pages = <Widget>[
    HomePage(),
    BrowsePage(),
    SavedPage(),
    AccountPage(),
  ];

  static const _items = <_NavItem>[
    _NavItem('Home', Icons.home_outlined, Icons.home_rounded),
    _NavItem('Browse', Icons.grid_view_outlined, Icons.grid_view_rounded),
    _NavItem('Saved', Icons.favorite_border_rounded, Icons.favorite_rounded),
    _NavItem('Account', Icons.person_outline_rounded, Icons.person_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: p.surface,
          border: Border(top: BorderSide(color: p.outline)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 58,
            child: Row(
              children: [
                for (var i = 0; i < _items.length; i++)
                  Expanded(
                    child: InkWell(
                      onTap: () => setState(() => _index = i),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            i == _index
                                ? _items[i].activeIcon
                                : _items[i].icon,
                            size: 21,
                            color: i == _index ? p.primary : p.textMuted,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            _items[i].label,
                            style: AppText.bodySm.copyWith(
                              fontSize: 10.5,
                              fontWeight: i == _index
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color:
                                  i == _index ? p.primary : p.textMuted,
                            ),
                          ),
                        ],
                      ),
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

class _NavItem {
  const _NavItem(this.label, this.icon, this.activeIcon);

  final String label;
  final IconData icon;
  final IconData activeIcon;
}
