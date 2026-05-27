import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  // Action to show the profile/logout menu
  void _showProfileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: AppColors.cardSurface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(backgroundColor: AppColors.primaryBlue, radius: 24, child: Text('OP', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Acme Logistics', style: TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('Enterprise Admin', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                  ],
                )
              ],
            ),
            const SizedBox(height: 32),
            _buildMenuButton(
              context,
              icon: Icons.smartphone,
              label: 'Switch to Agent Terminal',
              onTap: () {
                Navigator.pop(context); // Close sheet
                context.go('/route');   // Navigate to Agent
              },
            ),
            const SizedBox(height: 12),
            _buildMenuButton(
              context,
              icon: Icons.logout,
              label: 'Sign Out',
              color: AppColors.statusRed,
              onTap: () {
                Navigator.pop(context); // Close sheet
                context.go('/login');   // Navigate to Login
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context, {required IconData icon, required String label, required VoidCallback onTap, Color color = AppColors.textPrimary}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.bgDark.withOpacity(0.5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 16),
            Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 100),
        children: [
          // Header with Clickable Profile Avatar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Operations', style: TextStyle(color: AppColors.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
                    Text('Live fleet overview', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => _showProfileMenu(context),
                child: const CircleAvatar(
                  backgroundColor: AppColors.primaryBlue, 
                  radius: 20, 
                  child: Text('OP', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Flexible Stat Grid using Columns/Rows
          Column(
            children: [
              Row(
                children: [
                  Expanded(child: _buildStatCard('Total\nDeliveries', '1,284', Icons.inventory_2, AppColors.primaryBlue)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildStatCard('Completed\nToday', '1,147', Icons.verified_user, AppColors.statusGreen)),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildStatCard('In\nTransit', '94', Icons.local_shipping, AppColors.primaryCyan)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildStatCard('Attention\nNeeded', '7', Icons.warning_amber, AppColors.statusRed)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),

          const Text('LIVE OPERATIONS', style: TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          const SizedBox(height: 16),
          
          _buildMobileListRow('TR-48201', 'Helena Voss', '278 Market St, SF', 'Marcus C.', 'In Transit', AppColors.primaryCyan),
          const SizedBox(height: 12),
          _buildMobileListRow('TR-48198', 'Omar Khalil', '1 Hacker Way, MP', 'Aisha P.', 'Verified', AppColors.statusGreen),
          const SizedBox(height: 12),
          _buildMobileListRow('TR-48195', 'Priya Anand', '525 Brannan St, SF', 'Yuki T.', 'Verified', AppColors.statusGreen),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(color: AppColors.cardSurface, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.cardBorder)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 16),
          Text(value, style: const TextStyle(color: AppColors.textPrimary, fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildMobileListRow(String id, String name, String address, String agent, String status, Color statusColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.cardSurface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.cardBorder)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(id, style: const TextStyle(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold)),
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: statusColor.withOpacity(0.15), borderRadius: BorderRadius.circular(8)), child: Text(status, style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold))),
            ],
          ),
          const SizedBox(height: 8),
          Text(name, style: const TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Row(children: [const Icon(Icons.location_on, color: AppColors.textSecondary, size: 14), const SizedBox(width: 4), Expanded(child: Text(address, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12), overflow: TextOverflow.ellipsis))]),
          const SizedBox(height: 12),
          Row(children: [const Icon(Icons.person, color: AppColors.primaryBlue, size: 14), const SizedBox(width: 4), Text('Assigned to: $agent', style: const TextStyle(color: AppColors.primaryBlue, fontSize: 12, fontWeight: FontWeight.bold))]),
        ],
      ),
    );
  }
}