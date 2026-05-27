import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class RouteScreen extends StatelessWidget {
  const RouteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 20.0, bottom: 100.0),
        children: [
          _buildHeader(),
          const SizedBox(height: 24),
          _buildProgressCard(),
          const SizedBox(height: 32),
          const Text(
            'YOUR ROUTE',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          _buildDeliveryCard(
            context: context, // Passed context for routing
            id: 'TR-48201',
            name: 'Helena Voss',
            address: '278 Market St, San Francisco, CA',
            packageType: 'Documents',
            distance: '3.2 km',
            eta: 'ETA 12 min',
            tag: 'Critical',
            tagColor: AppColors.statusRed,
          ),
          const SizedBox(height: 16),
          _buildDeliveryCard(
            context: context, // Passed context for routing
            id: 'TR-48198',
            name: 'Ethan Moore',
            address: '1455 Market St, San Francisco, CA',
            packageType: 'Legal Docs',
            distance: '2.1 km',
            eta: 'ETA Failed verification',
            tag: 'Express',
            tagColor: AppColors.primaryCyan,
          ),
           const SizedBox(height: 16),
          _buildDeliveryCard(
            context: context, // Passed context for routing
            id: 'TR-48187',
            name: 'Sara Lindqvist',
            address: '799 Folsom St, San Francisco, CA',
            packageType: 'Documents',
            distance: '7.8 km',
            eta: 'ETA 32 min',
            tag: 'Standard',
            tagColor: AppColors.primaryBlue,
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Good morning', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
            Text('Marcus', style: TextStyle(color: AppColors.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
        CircleAvatar(
          radius: 20,
          backgroundColor: AppColors.primaryBlue.withOpacity(0.8),
          child: const Text('MC', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildProgressCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Today\'s progress', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
              Text('2/5', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            height: 6,
            width: double.infinity,
            decoration: BoxDecoration(color: AppColors.bgDark, borderRadius: BorderRadius.circular(3)),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: 0.4,
              child: Container(decoration: BoxDecoration(color: AppColors.statusGreen, borderRadius: BorderRadius.circular(3))),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('3', style: TextStyle(color: AppColors.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('Active tasks', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text('40%', style: TextStyle(color: AppColors.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('Complete', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryCard({
    required BuildContext context,
    required String id,
    required String name,
    required String address,
    required String packageType,
    required String distance,
    required String eta,
    required String tag,
    required Color tagColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: tagColor.withOpacity(0.15), borderRadius: BorderRadius.circular(6)),
                child: Row(
                  children: [
                    Icon(Icons.bolt, color: tagColor, size: 12),
                    const SizedBox(width: 4),
                    Text(tag, style: TextStyle(color: tagColor, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(id, style: const TextStyle(color: AppColors.textSecondary, fontSize: 10)),
            ],
          ),
          const SizedBox(height: 12),
          Text(name, style: const TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 2.0),
                child: Icon(Icons.location_on_outlined, color: AppColors.textSecondary, size: 14),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  address, 
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 2.0),
                child: Icon(Icons.inventory_2_outlined, color: AppColors.textSecondary, size: 14),
              ),
              const SizedBox(width: 4),
              // FIX: Wrapped this text in an Expanded widget so it wraps on small screens
              Expanded(
                child: Text(
                  '$packageType  ·  $distance  ·  $eta', 
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [AppColors.primaryBlue, AppColors.primaryCyan]),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  context.go('/route/delivery/$id'); 
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Start delivery', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}