import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/core/enum/swipe_direction_enum.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/animations/card_swipper_animation.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';
import 'package:real_estate/features/data/model/estate_model.dart';

import '../../../../core/utils/color/color.dart';

class EstateDiscoverScreen extends StatefulWidget {
  const EstateDiscoverScreen({super.key});

  @override
  State<EstateDiscoverScreen> createState() => _EstateDiscoverScreenState();
}

class _EstateDiscoverScreenState extends State<EstateDiscoverScreen> {
  final List<EstateModel> _estates = [
    EstateModel(
      id: '1',
      title: 'شقة فاخرة في حي العليا',
      price: 1200000,
      location: 'الرياض، السعودية',
      imageUrl:
          'https://media.newhomeinc.com/348/2022/11/30/The-Apex-Georgian-Elevation-1.jpeg?width=1920&height=1280&fit=bounds&ois=db08613',
      bedrooms: 3,
      bathrooms: 2,
      area: 150,
      dateAdded: DateTime.now().subtract(const Duration(days: 2)),
      description: 'شقة فاخرة في أفضل أحياء الرياض، تشطيب سوبر ديلوكس، موقع مميز قريب من الخدمات',
      features: ['موقف سيارات', 'مسبح', 'صالة ألعاب', 'حديقة'],
    ),
    EstateModel(
      id: '2',
      title: 'فيلا حديثة على البحر',
      price: 2500000,
      location: 'جدة، السعودية',
      imageUrl:
          'https://imagescdn.homes.com/i2/_sYu0oS5JM2OXZLrKuiDaU0NX0gbrvzJGYgJXF_8vQU/117/733-sirius-ln-york-sc-primaryphoto.jpg?p=1',
      bedrooms: 4,
      bathrooms: 3,
      area: 280,
      dateAdded: DateTime.now().subtract(const Duration(days: 5)),
      description: 'فيلا راقية مطلة على البحر الأحمر، تصميم عصري، مساحة واسعة، إطلالة بانورامية',
      features: ['إطلالة على البحر', 'حديقة خاصة', 'موقف متعدد', 'تشطيب فاخر'],
    ),
    EstateModel(
      id: '3',
      title: 'شقة عائلية في الدمام',
      price: 800000,
      location: 'الدمام، السعودية',
      imageUrl:
          'https://imagescdn.homes.com/i2/_sYu0oS5JM2OXZLrKuiDaU0NX0gbrvzJGYgJXF_8vQU/117/733-sirius-ln-york-sc-primaryphoto.jpg?p=1',
      bedrooms: 2,
      bathrooms: 2,
      area: 120,
      dateAdded: DateTime.now().subtract(const Duration(days: 1)),
      description: 'شقة عائلية مناسبة في حي هادئ، قريبة من المدارس والأسواق، تشطيب جيد',
      features: ['نظام أمن', 'مصاعد', 'قريبة من الخدمات', 'حي هادئ'],
    ),
    EstateModel(
      id: '4',
      title: 'استوديو أنيق للمفرد',
      price: 500000,
      location: 'المدينة المنورة',
      imageUrl:
          'https://imagescdn.homes.com/i2/_sYu0oS5JM2OXZLrKuiDaU0NX0gbrvzJGYgJXF_8vQU/117/733-sirius-ln-york-sc-primaryphoto.jpg?p=1',
      bedrooms: 1,
      bathrooms: 1,
      area: 80,
      dateAdded: DateTime.now().subtract(const Duration(days: 3)),
      description: 'استوديو مفروش بالكامل، موقع استراتيجي قريب من الحرم، خدمات متكاملة',
      features: ['مفروش', 'خدمات متكاملة', 'قريب من الحرم', 'إنترنت مجاني'],
    ),
    EstateModel(
      id: '5',
      title: 'فيلا راقية في الخبر',
      price: 3000000,
      location: 'الخبر، السعودية',
      imageUrl:
          'https://imagescdn.homes.com/i2/_sYu0oS5JM2OXZLrKuiDaU0NX0gbrvzJGYgJXF_8vQU/117/733-sirius-ln-york-sc-primaryphoto.jpg?p=1',
      bedrooms: 5,
      bathrooms: 4,
      area: 350,
      dateAdded: DateTime.now().subtract(const Duration(days: 7)),
      description: 'فيلا فاخرة في أرقى أحياء الخبر، مساحة شاسعة، تصميم معماري متميز',
      features: ['حمام سباحة', 'حديقة خاصة', 'صالون ضيوف', 'غرفة سائق'],
    ),
  ];

  final List<EstateModel> _favorites = [];
  final List<EstateModel> _saved = [];
  final List<EstateModel> _skipped = [];

  void _onSwipe(int index, SwipeDirectionEnum direction) {
    final estate = _estates[index];
    String directionText = '';
    Color snackColor = AppColor.primary;

    switch (direction) {
      case SwipeDirectionEnum.left:
        directionText = '❌ غير معجب';
        snackColor = AppColor.error;
        _skipped.add(estate);
        break;
      case SwipeDirectionEnum.right:
        directionText = '💚 معجب';
        snackColor = AppColor.success;
        _favorites.add(estate);
        break;
      case SwipeDirectionEnum.up:
        directionText = '⭐ مفضل';
        snackColor = AppColor.warning;
        // يمكن إضافة لمنطقة المفضلة الخاصة
        break;
      case SwipeDirectionEnum.down:
        directionText = '📝 حفظ';
        snackColor = AppColor.info;
        _saved.add(estate);
        break;
      case SwipeDirectionEnum.none:
        directionText = 'بدون';
        break;
    }

    print('🔄 Swiped card $index: $directionText - ${estate.title}');
    print('📊 الإحصائيات - مفضلة: ${_favorites.length}, محفوظة: ${_saved.length}, مرفوضة: ${_skipped.length}');

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(_getSwipeIcon(direction), color: Colors.white),
            8.kW,
            Expanded(child: Text('$directionText: ${estate.title}', style: const TextStyle(color: Colors.white))),
          ],
        ),
        backgroundColor: snackColor,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  IconData _getSwipeIcon(SwipeDirectionEnum direction) {
    switch (direction) {
      case SwipeDirectionEnum.left:
        return Icons.close;
      case SwipeDirectionEnum.right:
        return Icons.favorite;
      case SwipeDirectionEnum.up:
        return Icons.star;
      case SwipeDirectionEnum.down:
        return Icons.bookmark;
      case SwipeDirectionEnum.none:
        return Icons.info;
    }
  }

  void _onTap(int index) {
    final estate = _estates[index];
    print('👆 Tapped card: ${estate.title}');

    // الانتقال لصفحة تفاصيل العقار
    _showEstateDetails(estate);
  }

  void _onDoubleTap(int index) {
    final estate = _estates[index];
    print('👆👆 Double tapped card: ${estate.title}');

    // إضافة/إزالة من المفضلة
    setState(() {
      if (_favorites.any((e) => e.id == estate.id)) {
        _favorites.removeWhere((e) => e.id == estate.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('تم إزالة ${estate.title} من المفضلة'), backgroundColor: AppColor.warning),
        );
      } else {
        _favorites.add(estate);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('تم إضافة ${estate.title} إلى المفضلة'), backgroundColor: AppColor.success),
        );
      }
    });
  }

  void _onEnd() {
    print('🏁 No more cards');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('🎉 انتهت العقارات المقترحة!'),
        backgroundColor: AppColor.primary,
        duration: Duration(seconds: 3),
      ),
    );
  }

  void _showEstateDetails(EstateModel estate) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(20.sp), topRight: Radius.circular(20.sp)),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // صورة العقار
                Stack(
                  children: [
                    Container(
                      height: 250.h,
                      width: double.infinity,
                      child: CachedNetworkImage(
                        imageUrl: estate.imageUrl,
                        fit: BoxFit.cover,
                        placeholder:
                            (context, url) => Container(
                              color: Colors.grey[200],
                              child: Center(child: CircularProgressIndicator(color: AppColor.primary)),
                            ),
                        errorWidget:
                            (context, url, error) => Container(
                              color: Colors.grey[200],
                              child: Icon(Icons.home_work_outlined, size: 80.w, color: Colors.grey),
                            ),
                      ),
                    ),
                    Positioned(
                      top: 16.w,
                      left: 16.w,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(12.sp),
                        ),
                        child: Text(
                          estate.formattedPrice,
                          style: TextStyle(
                            fontSize: FontSize.font16size,
                            fontWeight: FontWeight.bold,
                            color: AppColor.primary,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 16.w,
                      right: 16.w,
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: IconButton(
                          icon: Icon(
                            _favorites.any((e) => e.id == estate.id) ? Icons.favorite : Icons.favorite_border,
                            color: AppColor.error,
                          ),
                          onPressed: () {
                            setState(() {
                              if (_favorites.any((e) => e.id == estate.id)) {
                                _favorites.removeWhere((e) => e.id == estate.id);
                              } else {
                                _favorites.add(estate);
                              }
                            });
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    ),
                  ],
                ),

                // تفاصيل العقار
                Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        estate.title,
                        style: TextStyle(
                          fontSize: FontSize.font16size,
                          fontWeight: FontWeight.bold,
                          color: AppColor.textPrimary,
                        ),
                      ),
                      8.kH,
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 18.w, color: AppColor.textSecondary),
                          6.kW,
                          Text(
                            estate.location,
                            style: TextStyle(fontSize: FontSize.font16size, color: AppColor.textSecondary),
                          ),
                        ],
                      ),
                      16.kH,
                      Text(
                        estate.description,
                        style: TextStyle(fontSize: FontSize.font16size, color: AppColor.textSecondary, height: 1.5),
                      ),
                      20.kH,
                      _buildFeaturesGrid(estate.features),
                      20.kH,
                      _buildEstateStats(estate),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        title: const Text('اكتشف العقارات'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: Badge(
              label: Text(_favorites.length.toString()),
              isLabelVisible: _favorites.isNotEmpty,
              child: const Icon(Icons.favorite),
            ),
            onPressed: () {
              // الانتقال لصفحة المفضلة
            },
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // فتح فلتر البحث
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'اكتشف العقارات المناسبة لك',
              style: TextStyle(fontSize: FontSize.font16size, fontWeight: FontWeight.bold, color: AppColor.textPrimary),
            ),
            10.kH,
            Text(
              'اسحب البطاقات في أي اتجاه للتعبير عن رأيك',
              style: TextStyle(fontSize: FontSize.font16size, color: AppColor.textSecondary),
            ),
            20.kH,
            Expanded(
              child:
                  _estates.isEmpty
                      ? _buildEmptyState()
                      : CardSwiper(
                        cards: _estates.map((estate) => _buildEstateCard(estate)).toList(),
                        onSwipe: _onSwipe,
                        onTap: _onTap,
                        onDoubleTap: _onDoubleTap,
                        onEnd: _onEnd,
                        cardWidth: 320,
                        cardHeight: 450,
                        padding: 15,
                        scaleFactor: 0.92,
                        maxAngle: 25,
                        isLoop: false,
                        allowVerticalSwipe: true,
                        allowHorizontalSwipe: true,
                      ),
            ),
          ],
        ),
      ),
    );

  Widget _buildFeaturesGrid(List<String> features) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'المميزات',
          style: TextStyle(fontSize: FontSize.font16size, fontWeight: FontWeight.bold, color: AppColor.textPrimary),
        ),
        12.kH,
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children:
          features
              .map(
                (feature) => Chip(label: Text(feature), backgroundColor: AppColor.primary.withValues(alpha: 0.1)),
          )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildEstateStats(EstateModel estate) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(color: AppColor.background, borderRadius: BorderRadius.circular(12.sp)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(Icons.bed, '${estate.bedrooms} غرف'),
          _buildStatItem(Icons.bathtub, '${estate.bathrooms} حمام'),
          _buildStatItem(Icons.zoom_out_map, '${estate.area} م²'),
          _buildStatItem(Icons.calendar_today, '${DateTime.now().difference(estate.dateAdded).inDays} أيام'),
        ],
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, size: 24.w, color: AppColor.primary),
        4.kH,
        Text(
          text,
          style: TextStyle(fontSize: FontSize.font16size, color: AppColor.textSecondary, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildEstateCard(EstateModel estate) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.sp),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
            spreadRadius: -5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة العقار
          ClipRRect(
            borderRadius: BorderRadius.only(topLeft: Radius.circular(20.sp), topRight: Radius.circular(20.sp)),
            child: Stack(
              children: [
                Container(
                  height: 250.h,
                  width: double.infinity,
                  child: CachedNetworkImage(
                    imageUrl: estate.imageUrl,
                    fit: BoxFit.cover,
                    placeholder:
                        (context, url) => Container(
                      color: Colors.grey[200],
                      child: Center(child: CircularProgressIndicator(color: AppColor.primary)),
                    ),
                    errorWidget:
                        (context, url, error) => Container(
                      color: Colors.grey[200],
                      child: Icon(Icons.home_work_outlined, size: 80.w, color: Colors.grey),
                    ),
                  ),
                ),
                // شريط السعر
                Positioned(
                  top: 16.w,
                  left: 16.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(12.sp),
                    ),
                    child: Text(
                      estate.formattedPrice,
                      style: TextStyle(
                        fontSize: FontSize.font16size,
                        fontWeight: FontWeight.bold,
                        color: AppColor.primary,
                      ),
                    ),
                  ),
                ),
                if (_favorites.any((e) => e.id == estate.id))
                  Positioned(
                    top: 16.w,
                    right: 16.w,
                    child: Container(
                      padding: EdgeInsets.all(6.w),
                      decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: Icon(Icons.favorite, color: AppColor.error, size: 20.w),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  estate.title,
                  style: TextStyle(
                    fontSize: FontSize.font16size,
                    fontWeight: FontWeight.bold,
                    color: AppColor.textPrimary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                8.kH,
                Row(
                  children: [
                    Icon(Icons.location_on, size: 18.w, color: AppColor.textSecondary),
                    6.kW,
                    Expanded(
                      child: Text(
                        estate.location,
                        style: TextStyle(fontSize: FontSize.font16size, color: AppColor.textSecondary),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                16.kH,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildFeature(Icons.bed, '${estate.bedrooms} غرف'),
                    _buildFeature(Icons.bathtub, '${estate.bathrooms} حمام'),
                    _buildFeature(Icons.zoom_out_map, '${estate.area} م²'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeature(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, size: 24.w, color: AppColor.primary),
        4.kH,
        Text(
          text,
          style: TextStyle(fontSize: FontSize.font16size, color: AppColor.textSecondary, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 80.w, color: AppColor.textSecondary),
          20.kH,
          Text(
            'لا توجد عقارات متاحة',
            style: TextStyle(fontSize: FontSize.font16size, color: AppColor.textSecondary, fontWeight: FontWeight.bold),
          ),
          10.kH,
          Text(
            'جرب تغيير فلتر البحث أو إعادة تعيين التفضيلات',
            style: TextStyle(fontSize: FontSize.font16size, color: AppColor.textSecondary),
            textAlign: TextAlign.center,
          ),
          20.kH,
          ElevatedButton(
            onPressed: () {
              setState(() {
                _favorites.clear();
                _saved.clear();
                _skipped.clear();
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.sp)),
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
            ),
            child: Text('إعادة تعيين التفضيلات', style: TextStyle(fontSize: FontSize.font16size, color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
