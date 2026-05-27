import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import '../../../../core/theme/app_colors.dart';

class VerificationWizardScreen extends StatefulWidget {
  final String deliveryId;

  const VerificationWizardScreen({super.key, required this.deliveryId});

  @override
  State<VerificationWizardScreen> createState() => _VerificationWizardScreenState();
}

class _VerificationWizardScreenState extends State<VerificationWizardScreen> {
  int _currentStep = 1; // 1: Photo, 2: GPS, 3: OTP
  String _otpCode = '';
  bool _isOtpValid = false;

  // --- CAMERA STATE ---
  CameraController? _cameraController;
  bool _isCameraInitialized = false;
  XFile? _capturedImage;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isNotEmpty) {
        _cameraController = CameraController(
          cameras.first, // Usually the back camera
          ResolutionPreset.medium,
          enableAudio: false,
        );
        await _cameraController!.initialize();
        if (mounted) {
          setState(() {
            _isCameraInitialized = true;
          });
        }
      }
    } catch (e) {
      debugPrint("Camera initialization error: $e");
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < 3) {
      setState(() => _currentStep++);
    } else {
      context.go('/route');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTopNav(context),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              children: [
                _buildDeliveryHeader(),
                const SizedBox(height: 24),
                _buildStepContent(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopNav(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, top: 8),
      child: TextButton.icon(
        onPressed: () {
          if (_currentStep > 1) {
            setState(() => _currentStep--);
          } else {
            context.pop();
          }
        },
        icon: const Icon(Icons.arrow_back, color: AppColors.textSecondary, size: 18),
        label: const Text('Back', style: TextStyle(color: AppColors.textSecondary)),
      ),
    );
  }

  Widget _buildDeliveryHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.cardSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.deliveryId, style: const TextStyle(color: AppColors.textSecondary, fontSize: 10)),
              const SizedBox(height: 4),
              const Text('Helena Voss', style: TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              const Text('278 Market St, San Francisco, CA', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildProgressBar(isActive: _currentStep >= 1)),
            const SizedBox(width: 8),
            Expanded(child: _buildProgressBar(isActive: _currentStep >= 2)),
            const SizedBox(width: 8),
            Expanded(child: _buildProgressBar(isActive: _currentStep >= 3)),
          ],
        ),
      ],
    );
  }

  Widget _buildProgressBar({required bool isActive}) {
    return Container(
      height: 4,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primaryCyan : AppColors.cardBorder,
        borderRadius: BorderRadius.circular(2),
        boxShadow: isActive ? [BoxShadow(color: AppColors.primaryCyan.withOpacity(0.5), blurRadius: 4)] : null,
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 1: return _buildStep1Photo();
      case 2: return _buildStep2GPS();
      case 3: return _buildStep3OTP();
      default: return const SizedBox.shrink();
    }
  }

  Widget _buildStep1Photo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Step 1 · Capture proof photo', style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Container(
          height: 320,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.bgDark,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _capturedImage != null ? AppColors.statusGreen : AppColors.cardBorder, width: 2),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: _capturedImage != null
                ? Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.file(File(_capturedImage!.path), fit: BoxFit.cover),
                      Positioned(top: 16, left: 16, child: _buildStatusBadge('Photo captured', AppColors.statusGreen)),
                      Positioned(
                        bottom: 16, right: 16,
                        child: FloatingActionButton.small(
                          backgroundColor: AppColors.cardSurface.withOpacity(0.8),
                          onPressed: () => setState(() => _capturedImage = null),
                          child: const Icon(Icons.refresh, color: Colors.white),
                        ),
                      ),
                    ],
                  )
                : _isCameraInitialized && _cameraController != null
                    ? Stack(
                        fit: StackFit.expand,
                        children: [
                          CameraPreview(_cameraController!),
                          Positioned(
                            bottom: 20, left: 0, right: 0,
                            child: Center(
                              child: GestureDetector(
                                onTap: () async {
                                  try {
                                    final image = await _cameraController!.takePicture();
                                    setState(() => _capturedImage = image);
                                  } catch (e) {
                                    debugPrint(e.toString());
                                  }
                                },
                                child: Container(
                                  width: 64, height: 64,
                                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.primaryCyan, width: 3), color: Colors.white.withOpacity(0.2)),
                                  child: Center(child: Container(width: 50, height: 50, decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white))),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : const Center(child: CircularProgressIndicator(color: AppColors.primaryCyan)),
          ),
        ),
        const SizedBox(height: 24),
        Opacity(
          opacity: _capturedImage != null ? 1.0 : 0.5,
          child: _buildPrimaryButton('Continue', Icons.upload_outlined, _capturedImage != null ? _nextStep : () {}),
        ),
      ],
    );
  }

  Widget _buildStep2GPS() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Step 2 · Capture live GPS', style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: AppColors.cardSurface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.cardBorder)),
          child: Column(
            children: [
               _buildStatusBadge('Location verified', AppColors.statusGreen),
               const SizedBox(height: 16),
               Container(
                 height: 120,
                 decoration: BoxDecoration(color: AppColors.bgDark.withOpacity(0.5), borderRadius: BorderRadius.circular(12)),
                 child: Center(
                   child: Container(
                     padding: const EdgeInsets.all(8),
                     decoration: BoxDecoration(color: AppColors.statusGreen.withOpacity(0.2), shape: BoxShape.circle),
                     child: const Icon(Icons.location_on, color: AppColors.statusGreen),
                   ),
                 ),
               ),
               const SizedBox(height: 16),
               const Align(
                 alignment: Alignment.centerLeft,
                 child: Text('37.77491° N · 122.41943° W\nAccuracy ±2.4m · Captured just now', style: TextStyle(color: AppColors.textSecondary, fontSize: 11, height: 1.5)),
               )
            ],
          ),
        ),
        const SizedBox(height: 24),
        _buildPrimaryButton('Continue', null, _nextStep),
      ],
    );
  }

  Widget _buildStep3OTP() {
    final defaultPinTheme = PinTheme(
      width: 56, height: 64,
      textStyle: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold),
      decoration: BoxDecoration(color: AppColors.bgDark.withOpacity(0.5), borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.cardBorder)),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: AppColors.primaryCyan, width: 2),
      boxShadow: [BoxShadow(color: AppColors.primaryCyan.withOpacity(0.2), blurRadius: 8, spreadRadius: 2)],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Step 3 · OTP verification', style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
          decoration: BoxDecoration(color: AppColors.cardSurface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.cardBorder)),
          child: Column(
            children: [
              const Icon(Icons.key, color: AppColors.primaryBlue),
              const SizedBox(height: 12),
              const Text('Ask the recipient for their 4-digit code', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
              const SizedBox(height: 24),
              Pinput(
                length: 4,
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: focusedPinTheme,
                onChanged: (value) {
                  setState(() {
                    _otpCode = value;
                    _isOtpValid = value.length == 4;
                  });
                },
              ),
              const SizedBox(height: 24),
              AnimatedOpacity(
                opacity: _isOtpValid ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                child: _buildStatusBadge('Code verified', AppColors.statusGreen),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        if (_isOtpValid) HoldToConfirmButton(onConfirm: _nextStep),
      ],
    );
  }

  Widget _buildStatusBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withOpacity(0.3))),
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

  Widget _buildPrimaryButton(String text, IconData? icon, VoidCallback onTap) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.primaryBlue, AppColors.primaryCyan]), borderRadius: BorderRadius.circular(16)),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[Icon(icon, color: Colors.white, size: 20), const SizedBox(width: 8)],
                Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HoldToConfirmButton extends StatefulWidget {
  final VoidCallback onConfirm;
  const HoldToConfirmButton({super.key, required this.onConfirm});

  @override
  State<HoldToConfirmButton> createState() => _HoldToConfirmButtonState();
}

class _HoldToConfirmButtonState extends State<HoldToConfirmButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isComplete = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));
    _controller.addListener(() {
      setState(() {});
      if (_controller.value == 1.0 && !_isComplete) {
        _isComplete = true;
        widget.onConfirm();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) { if (!_isComplete) _controller.reverse(); },
      onTapCancel: () { if (!_isComplete) _controller.reverse(); },
      child: Container(
        height: 56, width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.cardBorder,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.primaryBlue.withOpacity(0.5)),
          boxShadow: [BoxShadow(color: AppColors.primaryCyan.withOpacity(0.2), blurRadius: 12)],
        ),
        child: Stack(
          children: [
            FractionallySizedBox(
              alignment: Alignment.centerLeft, widthFactor: _controller.value,
              child: Container(decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.primaryBlue, AppColors.primaryCyan]), borderRadius: BorderRadius.circular(15))),
            ),
            Center(child: Text(_isComplete ? 'Verifying...' : 'Press & hold to confirm delivery', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          ],
        ),
      ),
    );
  }
}