import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class EnterpriseProofsScreen extends StatelessWidget {
  const EnterpriseProofsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 100),
        children: [
          const Text('Proof Records', style: TextStyle(color: AppColors.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Cryptographically verified deliveries.', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
          const SizedBox(height: 24),
          
          _buildProofCard(context, 'TR-48198', 'Omar Khalil', '0x7a1f...c39e'),
          _buildProofCard(context, 'TR-48195', 'Priya Anand', '0x9b42...a11f'),
        ],
      ),
    );
  }

  Widget _buildProofCard(BuildContext context, String id, String name, String hash) {
    return InkWell(
      onTap: () => context.push('/proof/$id'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(color: AppColors.cardSurface, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.cardBorder)),
        child: Column(
          children: [
            Container(
              height: 120,
              decoration: const BoxDecoration(color: AppColors.bgDark, borderRadius: BorderRadius.vertical(top: Radius.circular(19))),
              child: const Center(child: Icon(Icons.shield_outlined, color: AppColors.statusGreen, size: 40)),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: const TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('Hash: $hash', style: const TextStyle(color: AppColors.textSecondary, fontSize: 12, fontFamily: 'monospace')),
                    ],
                  ),
                  const Icon(Icons.arrow_forward_ios, color: AppColors.textSecondary, size: 14),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}