import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/gradient_scaffold.dart';

class ProofRecordScreen extends StatelessWidget {
  final String deliveryId;

  const ProofRecordScreen({super.key, required this.deliveryId});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTopNav(context),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                children: [
                  _buildProofContainer(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopNav(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, top: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton.icon(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back, color: AppColors.textSecondary, size: 18),
            label: const Text('Back to deliveries', style: TextStyle(color: AppColors.textSecondary)),
          ),
        ],
      ),
    );
  }

  Widget _buildProofContainer(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. The Captured Photo Area
          Container(
            height: 250,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColors.bgDark,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(23), topRight: Radius.circular(23)),
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(Icons.camera_alt_outlined, color: AppColors.textSecondary.withOpacity(0.3), size: 64),
                ),
                Positioned(
                  top: 16, left: 16,
                  child: _buildStatusBadge('Verified handoff', AppColors.statusGreen),
                ),
                Positioned(
                  bottom: 16, right: 16,
                  child: Text(deliveryId, style: const TextStyle(color: AppColors.textSecondary, fontSize: 10)),
                )
              ],
            ),
          ),
          
          // 2. The Header and Actions
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // THIS ROW IS WHERE THE FIX IS APPLIED
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Omar Khalil', style: TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
                          SizedBox(height: 4),
                          Text('1 Hacker Way, Menlo Park, CA', style: TextStyle(color: AppColors.textSecondary, fontSize: 12), overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.share_outlined, color: AppColors.textPrimary, size: 20),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => context.push('/certificate/$deliveryId'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryBlue.withOpacity(0.2),
                            foregroundColor: AppColors.primaryBlue,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          icon: const Icon(Icons.description_outlined, size: 16),
                          label: const Text('Cert', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 32),
                
                // 3. The Data Grid
                Row(
                  children: [
                    Expanded(child: _buildDataCell('VERIFIED AT', '5/10/2025,\n2:01 PM')),
                    const SizedBox(width: 12),
                    Expanded(child: _buildDataCell('OTP', '9304')),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _buildDataCell('AGENT', 'Aisha Patel')),
                    const SizedBox(width: 12),
                    Expanded(child: _buildDataCell('PACKAGE', 'Electronics')),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _buildDataCell('GPS', '37.4848,\n-122.1483', icon: Icons.location_on)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildDataCell('HASH', '0x7a1f...c39e')),
                  ],
                ),
                
                const SizedBox(height: 32),
                
                // 4. Download Bundle Button
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.cardSurface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () {},
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.download_outlined, color: AppColors.textSecondary, size: 20),
                            SizedBox(width: 8),
                            Text('Download bundle', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle_outline, color: color, size: 16),
          const SizedBox(width: 8),
          Text(text, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildDataCell(String label, String value, {IconData? icon}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.bgDark.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (icon != null) ...[Icon(icon, color: AppColors.primaryBlue, size: 14), const SizedBox(width: 4)],
              Expanded(child: Text(value, style: const TextStyle(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.w500))),
            ],
          ),
        ],
      ),
    );
  }
}