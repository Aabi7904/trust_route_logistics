import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class NewDeliveryScreen extends StatelessWidget {
  const NewDeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 100),
        children: [
          const Text('Deploy Mission', style: TextStyle(color: AppColors.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: AppColors.cardSurface, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.cardBorder)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('RECIPIENT & DESTINATION', style: TextStyle(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                _buildField('Customer Name', 'e.g. Lena Park'),
                const SizedBox(height: 12),
                _buildField('Phone Number', 'e.g. +1 415 555 0101'),
                const SizedBox(height: 12),
                _buildField('Destination Address', 'Full address'),
                const SizedBox(height: 12),
                _buildField('Package Type', 'e.g. Documents', isDropdown: true),
              ],
            ),
          ),
          const SizedBox(height: 16),
          
          const Text('ASSIGN AGENT', style: TextStyle(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          const SizedBox(height: 12),
          SizedBox(
            height: 80,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildAgentCard('Marcus', 'Available', true),
                _buildAgentCard('Aisha', 'Available', false),
                _buildAgentCard('Diego', 'Offline', false),
              ],
            ),
          ),
          
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            icon: const Icon(Icons.send, color: Colors.white),
            label: const Text('Deploy Mission', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          )
        ],
      ),
    );
  }

  Widget _buildField(String label, String hint, {bool isDropdown = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(color: AppColors.bgDark.withOpacity(0.5), borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.cardBorder)),
      child: TextField(
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          border: InputBorder.none,
          labelText: label,
          labelStyle: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
          suffixIcon: isDropdown ? const Icon(Icons.arrow_drop_down, color: AppColors.textSecondary) : null,
        ),
      ),
    );
  }

  Widget _buildAgentCard(String name, String status, bool isSelected) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primaryBlue.withOpacity(0.2) : AppColors.cardSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isSelected ? AppColors.primaryBlue : AppColors.cardBorder),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(name, style: TextStyle(color: AppColors.textPrimary, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 6, height: 6, decoration: BoxDecoration(color: status == 'Available' ? AppColors.statusGreen : AppColors.textSecondary, shape: BoxShape.circle)),
              const SizedBox(width: 4),
              Text(status, style: const TextStyle(color: AppColors.textSecondary, fontSize: 10)),
            ],
          )
        ],
      ),
    );
  }
}