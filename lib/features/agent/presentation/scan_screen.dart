import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class ScanScreen extends StatelessWidget {
  const ScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            'Scan parcel',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          // Scanner Viewport Mockup
          Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              color: AppColors.cardSurface.withOpacity(0.5),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: AppColors.primaryBlue.withOpacity(0.5), width: 2),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryBlue.withOpacity(0.1),
                  blurRadius: 40,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Icon(
                  Icons.qr_code_scanner,
                  color: AppColors.primaryBlue,
                  size: 100,
                ),
                // Mock scanning line
                Positioned(
                  top: 150,
                  child: Container(
                    width: 250,
                    height: 2,
                    decoration: BoxDecoration(
                      color: AppColors.primaryCyan,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryCyan.withOpacity(0.6),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'Align QR within the frame to load delivery',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}