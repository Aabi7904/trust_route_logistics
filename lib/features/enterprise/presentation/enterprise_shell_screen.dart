import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/gradient_scaffold.dart';

class EnterpriseShellScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const EnterpriseShellScreen({super.key, required this.navigationShell});

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      body: navigationShell,
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0, top: 8.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.cardSurface,
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: AppColors.cardBorder, width: 1.5),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 10))],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(child: _NavBarItem(icon: Icons.grid_view_rounded, label: 'Dash', isSelected: navigationShell.currentIndex == 0, onTap: () => _goBranch(0))),
                Expanded(child: _NavBarItem(icon: Icons.add_box_outlined, label: 'Dispatch', isSelected: navigationShell.currentIndex == 1, onTap: () => _goBranch(1))),
                Expanded(child: _NavBarItem(icon: Icons.history, label: 'History', isSelected: navigationShell.currentIndex == 2, onTap: () => _goBranch(2))),
                Expanded(child: _NavBarItem(icon: Icons.shield_outlined, label: 'Proofs', isSelected: navigationShell.currentIndex == 3, onTap: () => _goBranch(3))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavBarItem({required this.icon, required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryBlue.withOpacity(0.8) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? Colors.white : AppColors.textSecondary, size: 20),
            const SizedBox(height: 4),
            Text(
              label, 
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.textSecondary, 
                fontSize: 10, 
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}