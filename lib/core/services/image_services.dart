import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/color/color.dart';

class ImageService {
  static final ImageService _instance = ImageService._internal();

  factory ImageService() => _instance;

  ImageService._internal();

  final ImagePicker _imagePicker = ImagePicker();

  Future<File?> pickImageFromGallery(
    BuildContext context, {
    double maxWidth = 800,
    double maxHeight = 800,
    int imageQuality = 85,
    bool shouldCrop = true,
  }) async {
    try {
      final status = await Permission.photos.request();
      if (!status.isGranted) {
        throw Exception('Photo library permission denied');
      }

      final XFile? pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        imageQuality: imageQuality,
      );

      if (pickedFile == null) return null;

      final File imageFile = File(pickedFile.path);

      if (shouldCrop) {
        return await cropImage(context, imageFile);
      }

      return imageFile;
    } catch (e) {
      debugPrint('ImageService - Error picking from gallery: $e');
      rethrow;
    }
  }

  Future<File?> pickImageFromCamera(
    BuildContext context, {
    double maxWidth = 800,
    double maxHeight = 800,
    int imageQuality = 85,
    bool shouldCrop = true,
  }) async {
    try {
      final cameraStatus = await Permission.camera.request();
      if (!cameraStatus.isGranted) {
        throw Exception('Camera permission denied');
      }

      final storageStatus = await Permission.storage.request();
      if (!storageStatus.isGranted) {
        throw Exception('Storage permission denied');
      }

      final XFile? pickedFile = await _imagePicker.pickImage(
        source: ImageSource.camera,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        imageQuality: imageQuality,
      );

      if (pickedFile == null) return null;

      final File imageFile = File(pickedFile.path);

      if (shouldCrop) {
        return await cropImage(context, imageFile);
      }

      return imageFile;
    } catch (e) {
      debugPrint('ImageService - Error capturing from camera: $e');
      rethrow;
    }
  }

  Future<File?> cropImage(
    BuildContext context,
    File imageFile, {
    CropAspectRatio? aspectRatio,
    List<CropAspectRatioPreset>? aspectRatioPresets,
    bool lockAspectRatio = true,
  }) async {
    try {
      final CroppedFile? croppedFile = await ImageCropper().cropImage(
        sourcePath: imageFile.path,
        aspectRatio: aspectRatio ?? const CropAspectRatio(ratioX: 1, ratioY: 1),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Image',
            toolbarColor: Colors.deepOrange,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.square,
            lockAspectRatio: lockAspectRatio,
            activeControlsWidgetColor: Colors.deepOrange,
            cropStyle: CropStyle.circle,
            backgroundColor: Colors.white,
            dimmedLayerColor: Colors.black.withValues(alpha: 0.6),
            cropFrameColor: Colors.white,
            cropGridColor: Colors.white.withValues(alpha: 0.3),
            showCropGrid: true,
            statusBarColor: Colors.deepOrange.shade900,
          ),
          IOSUiSettings(
            title: 'Crop Image',
            aspectRatioLockEnabled: lockAspectRatio,
            aspectRatioPickerButtonHidden: false,
            resetButtonHidden: false,
            rotateButtonsHidden: false,
          ),
          WebUiSettings(
            context: context,
            size: const CropperSize(width: 400, height: 400),
            zoomOnWheel: true,
            zoomOnTouch: true,
            zoomable: true,
          ),
        ],
      );

      return croppedFile != null ? File(croppedFile.path) : null;
    } catch (e) {
      debugPrint('ImageService - Error cropping image: $e');
      rethrow;
    }
  }

  Future<File?> pickOriginalImageFromGallery(BuildContext context) async =>
      pickImageFromGallery(context, shouldCrop: false);

  Future<File?> pickOriginalImageFromCamera(BuildContext context) async =>
      pickImageFromCamera(context, shouldCrop: false);

  Future<List<File>> pickMultipleImages({
    int maxImages = 5,
    double maxWidth = 800,
    double maxHeight = 800,
    int imageQuality = 85,
  }) async {
    try {
      final status = await Permission.photos.request();
      if (!status.isGranted) {
        throw Exception('Photo library permission denied');
      }

      final List<XFile> pickedFiles = await _imagePicker.pickMultiImage(
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        imageQuality: imageQuality,
      );

      return pickedFiles.map((file) => File(file.path)).toList();
    } catch (e) {
      debugPrint('ImageService - Error picking multiple images: $e');
      rethrow;
    }
  }

  Future<Map<Permission, PermissionStatus>> checkPermissions() async =>
      await [Permission.camera, Permission.photos, Permission.storage].request();

  Future<void> openAppSettings() async => await openAppSettings();

  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  void showImagePickerOptions(
    context, {
    required void Function() onGalleryImagePicked,
    required void Function() onCameraImagePicked,
  }) => showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder:
        (context) => Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(20.sp), topRight: Radius.circular(20.sp)),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40.w,
                  height: 4.h,
                  margin: EdgeInsets.symmetric(vertical: 12.h),
                  decoration: BoxDecoration(color: AppColor.lightGray, borderRadius: BorderRadius.circular(2.sp)),
                ),
                ListTile(
                  leading: Icon(Icons.photo_library, color: AppColor.secondary),
                  title: Text('Choose from Gallery'),
                  onTap: () {
                    onGalleryImagePicked;
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: Icon(Icons.camera_alt, color: AppColor.secondary),
                  title: Text('Take a Photo'),
                  onTap: () {
                    onCameraImagePicked;
                    Navigator.pop(context);
                  },
                ),
                10.kH,
              ],
            ),
          ),
        ),
  );
}
