import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/fade_in_slide.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/glass_container.dart';
import 'package:rafigni_navigation_app/l10n/app_localizations.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final ImagePicker _picker = ImagePicker();
  File? _idCardFront;
  File? _idCardBack;
  File? _drivingLicense;

  Future<void> _pickImage(String type) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        if (type == 'id_front') _idCardFront = File(image.path);
        if (type == 'id_back') _idCardBack = File(image.path);
        if (type == 'license') _drivingLicense = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          l10n.profileVerification,
          style: AppTextStyle.getStyle(20.sp, FontWeight.w800, AppColors.onSurface),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInSlide(
              duration: const Duration(milliseconds: 400),
              child: Text(
                'Trust & Safety First',
                style: AppTextStyle.getStyle(24.sp, FontWeight.w900, AppColors.onSurface),
              ),
            ),
            SizedBox(height: 8.h),
            FadeInSlide(
              duration: const Duration(milliseconds: 500),
              child: Text(
                'Verify your identity to unlock driver privileges and earn trust in the community.',
                style: AppTextStyle.getStyle(14.sp, FontWeight.w500, AppColors.onSurfaceVariant),
              ),
            ),
            SizedBox(height: 32.h),
            _buildUploadSection(
              title: 'National ID Card (Front)',
              file: _idCardFront,
              onTap: () => _pickImage('id_front'),
            ),
            SizedBox(height: 20.h),
            _buildUploadSection(
              title: 'National ID Card (Back)',
              file: _idCardBack,
              onTap: () => _pickImage('id_back'),
            ),
            SizedBox(height: 20.h),
            _buildUploadSection(
              title: 'Driving License',
              file: _drivingLicense,
              onTap: () => _pickImage('license'),
            ),
            SizedBox(height: 48.h),
            _buildSubmitButton(),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadSection({required String title, File? file, required VoidCallback onTap}) {
    return FadeInSlide(
      duration: const Duration(milliseconds: 600),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyle.getStyle(14.sp, FontWeight.w700, AppColors.onSurface),
          ),
          SizedBox(height: 12.h),
          GestureDetector(
            onTap: onTap,
            child: GlassContainer(
              height: 160.h,
              width: double.infinity,
              padding: EdgeInsets.zero,
              child: file != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(24.r),
                      child: Image.file(file, fit: BoxFit.cover),
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_a_photo_rounded, size: 32.sp, color: AppColors.primary),
                        SizedBox(height: 8.h),
                        Text(
                          'Upload Document',
                          style: AppTextStyle.getStyle(12.sp, FontWeight.w600, AppColors.primary),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  bool _isUploading = false;

  Future<void> _submitForVerification() async {
    if (_idCardFront == null || _idCardBack == null || _drivingLicense == null) return;

    setState(() => _isUploading = true);

    try {
      final supabase = Supabase.instance.client;
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) throw Exception('User not authenticated');

      // Upload Front ID
      await supabase.storage.from('verification').upload(
        '$userId/id_front.jpg',
        _idCardFront!,
        fileOptions: const FileOptions(upsert: true),
      );

      // Upload Back ID
      await supabase.storage.from('verification').upload(
        '$userId/id_back.jpg',
        _idCardBack!,
        fileOptions: const FileOptions(upsert: true),
      );

      // Upload License
      await supabase.storage.from('verification').upload(
        '$userId/license.jpg',
        _drivingLicense!,
        fileOptions: const FileOptions(upsert: true),
      );

      // Update Profile Status
      await supabase.from('profiles').update({
        'verification_status': 'pending',
      }).eq('id', userId);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Documents submitted for review!')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Upload failed: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  Widget _buildSubmitButton() {
    final bool isComplete = _idCardFront != null && _idCardBack != null && _drivingLicense != null;
    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: ElevatedButton(
        onPressed: (isComplete && !_isUploading) ? _submitForVerification : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          disabledBackgroundColor: AppColors.outlineVariant.withOpacity(0.2),
        ),
        child: _isUploading
            ? SizedBox(
                height: 24.w,
                width: 24.w,
                child: const CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
              )
            : Text(
                'Submit for Verification',
                style: AppTextStyle.getStyle(16.sp, FontWeight.w800, Colors.white),
              ),
      ),
    );
  }
}
