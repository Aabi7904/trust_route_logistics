import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/gradient_scaffold.dart';

class CertificateScreen extends StatelessWidget {
  final String deliveryId;

  const CertificateScreen({super.key, required this.deliveryId});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildTopNav(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16), // Reduced padding for mobile
                child: _buildCertificatePaper(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopNav(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton.icon(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back, color: AppColors.textSecondary, size: 18),
            label: const Text('Back', style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            icon: const Icon(Icons.download, size: 16),
            label: const Text('PDF', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildCertificatePaper() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24), // Reduced padding for mobile
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 40, offset: const Offset(0, 20))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Header - Fixed Overflow with Expanded
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(color: AppColors.primaryBlue, shape: BoxShape.circle),
                      child: const Text('TR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('TrustRoute', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
                          Text('Verified Authority', style: TextStyle(color: Colors.black54, fontSize: 10), overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('CERTIFICATE ID', style: TextStyle(color: Colors.black54, fontSize: 9, fontWeight: FontWeight.bold)),
                  Text(deliveryId, style: const TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.w600)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),
          
          // Title
          const Text('Certificate of Verified Delivery', style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          const SizedBox(height: 8),
          const Text('This document certifies the cryptographically verified handoff of the parcel below.', style: TextStyle(color: Colors.black54, fontSize: 11), textAlign: TextAlign.center),
          
          const SizedBox(height: 32),
          
          // Data Grid - Mobile Friendly
          Row(
            children: [
              Expanded(child: _buildLightDataCell('RECIPIENT', 'Omar Khalil')),
              const SizedBox(width: 12),
              Expanded(child: _buildLightDataCell('DESTINATION', 'Menlo Park, CA')),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildLightDataCell('PACKAGE', 'Electronics')),
              const SizedBox(width: 12),
              Expanded(child: _buildLightDataCell('PRIORITY', 'Express')),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildLightDataCell('AGENT', 'Aisha Patel')),
              const SizedBox(width: 12),
              Expanded(child: _buildLightDataCell('VERIFIED AT', '5/10/25 2:01 PM')),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildLightDataCell('GPS', '37.484, -122.148')),
              const SizedBox(width: 12),
              Expanded(child: _buildLightDataCell('OTP TOKEN', '9304')),
            ],
          ),
          const SizedBox(height: 12),
          _buildLightDataCell('VERIFICATION HASH', '0x7a1f...c39e', isFullWidth: true),
          
          const SizedBox(height: 48),
          
          // Footer Signatures & Barcode - Fixed overflow with Wrap
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: 16,
            runSpacing: 24,
            children: [
              // Mock Barcode
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.qr_code_2, size: 48, color: Colors.black.withOpacity(0.8)),
                  const SizedBox(height: 4),
                  const Text('Scan to verify', style: TextStyle(color: Colors.black54, fontSize: 9)),
                ],
              ),
              // Signature
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('A. Chen', style: TextStyle(color: Colors.black, fontSize: 20, fontStyle: FontStyle.italic)),
                  Container(height: 1, width: 100, color: Colors.black26),
                  const SizedBox(height: 4),
                  const Text('Authorized signature', style: TextStyle(color: Colors.black54, fontSize: 9)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),
          const Text('TrustRoute Inc. · San Francisco, CA · trustroute.io', style: TextStyle(color: Colors.black38, fontSize: 8), textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildLightDataCell(String label, String value, {bool isFullWidth = false}) {
    return Container(
      width: isFullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(12), // Reduced padding
      decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}