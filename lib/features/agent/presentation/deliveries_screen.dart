import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class DeliveriesScreen extends StatelessWidget {
  const DeliveriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 20.0, bottom: 100.0),
        children: [
          const Center(
            child: Text(
              'My deliveries',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 32),
          _buildDeliveryListItem(
            context: context,
            id: 'TR-48201',
            name: 'Helena Voss',
            address: '278 Market St, San Francisco, CA',
            status: 'Verified',
            statusColor: AppColors.statusGreen,
          ),
          const SizedBox(height: 12),
          _buildDeliveryListItem(
            context: context,
            id: 'TR-48198',
            name: 'Omar Khalil',
            address: '1 Hacker Way, Menlo Park, CA',
            status: 'Verified',
            statusColor: AppColors.statusGreen,
          ),
          const SizedBox(height: 12),
          _buildDeliveryListItem(
            context: context,
            id: 'TR-48195',
            name: 'Priya Anand',
            address: '525 Brannan St, San Francisco, CA',
            status: 'Verified',
            statusColor: AppColors.statusGreen,
          ),
          const SizedBox(height: 12),
          _buildDeliveryListItem(
            context: context,
            id: 'TR-48190',
            name: 'Ethan Moore',
            address: '1455 Market St, San Francisco, CA',
            status: 'Attention',
            statusColor: AppColors.statusRed,
          ),
          const SizedBox(height: 12),
          _buildDeliveryListItem(
            context: context,
            id: 'TR-48187',
            name: 'Sara Lindqvist',
            address: '799 Folsom St, San Francisco, CA',
            status: 'Pending',
            statusColor: AppColors.statusOrange,
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryListItem({
    required BuildContext context,
    required String id,
    required String name,
    required String address,
    required String status,
    required Color statusColor,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        // Only allow clicking through to proofs for verified deliveries
        if (status == 'Verified') {
          context.push('/proof/$id');
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.cardSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    address,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: statusColor.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: statusColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    status,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
