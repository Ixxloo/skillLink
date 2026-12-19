import 'package:flutter/material.dart';
import 'package:flutterproject/screens/explore_screen.dart';
import 'package:flutterproject/screens/post_screen.dart';
import 'package:flutterproject/screens/profile_screen.dart';
import 'package:flutterproject/store/app_store.dart';
import 'package:flutterproject/theme/app_colors.dart';

class MainShell extends StatefulWidget {
  final AppStore store;

  const MainShell({
    super.key,
    required this.store,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tabIndex = 1;

  void _refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ProfileScreen(
        store: widget.store,
        onChanged: _refresh,
      ),

      ExploreScreen(
        store: widget.store,
        onChanged: _refresh,
      ),

      post_screen(
        store: widget.store,
        onPosted: () {
          setState(() {
            _tabIndex = 1;
          });
        },
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,

      body: IndexedStack(
        index: _tabIndex,
        children: pages,
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            16, 8, 16, 12,
          ),

          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),

            child: BottomNavigationBar(
              currentIndex: _tabIndex,

              backgroundColor: AppColors.header,

              selectedItemColor: AppColors.onHeader,

              unselectedItemColor:
              AppColors.onHeader.withValues(alpha: 0.65),

              type: BottomNavigationBarType.fixed,

              elevation: 0,

              selectedFontSize: 13,
              unselectedFontSize: 12,

              onTap: (index) {
                setState(() {
                  _tabIndex = index;
                });
              },

              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  activeIcon: Icon(Icons.person),
                  label: 'Profile',
                ),

                BottomNavigationBarItem(
                  icon: Icon(Icons.explore_outlined),
                  activeIcon: Icon(Icons.explore),
                  label: 'Explore',
                ),

                BottomNavigationBarItem(
                  icon: Icon(Icons.add_box_outlined),
                  activeIcon: Icon(Icons.add_box),
                  label: 'Post',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}