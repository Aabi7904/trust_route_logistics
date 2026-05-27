import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class EnterpriseHistoryScreen extends StatelessWidget {
  const EnterpriseHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 100),
        children: [
          const Text('Delivery History', style: TextStyle(color: AppColors.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Complete archive of dispatched routes.', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
          const SizedBox(height: 24),
          
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(color: AppColors.cardSurface, borderRadius: BorderRadius.circular(100), border: Border.all(color: AppColors.cardBorder)),
            child: const TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(icon: Icon(Icons.search, color: AppColors.textSecondary), hintText: 'Search history...', hintStyle: TextStyle(color: AppColors.textSecondary), border: InputBorder.none),
            ),
          ),
          const SizedBox(height: 24),
          
          _buildHistoryCard('TR-48201', 'Helena Voss', 'May 10, 2:44 PM', 'In Transit', AppColors.primaryCyan),
          _buildHistoryCard('TR-48198', 'Omar Khalil', 'May 10, 1:12 PM', 'Verified', AppColors.statusGreen),
          _buildHistoryCard('TR-48195', 'Priya Anand', 'May 10, 11:50 AM', 'Verified', AppColors.statusGreen),
          _buildHistoryCard('TR-48190', 'Ethan Moore', 'May 10, 10:41 AM', 'Attention', AppColors.statusRed),
        ],
      ),
    );
  }

  Widget _buildHistoryCard(String id, String name, String time, String status, Color statusColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.cardSurface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.cardBorder)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(id, style: const TextStyle(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(name, style: const TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(time, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            ],
          ),
          Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: statusColor.withOpacity(0.15), borderRadius: BorderRadius.circular(20)), child: Text(status, style: TextStyle(color: statusColor, fontSize: 12, fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }
}