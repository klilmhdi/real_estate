import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:real_estate/core/extensions/validator_extension.dart';
import 'package:real_estate/core/utils/color/color.dart';

Widget customPhoneNumberField(BuildContext context, TextEditingController controller) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    IntlPhoneField(
      validator: (val) => val?.number.validatePhoneNumber() ?? 'Phone number is required',
      controller: controller,
      decoration: InputDecoration(
        hintStyle: const TextStyle(color: AppColor.darkGray, fontWeight: FontWeight.w300),
        fillColor: AppColor.lightGray,
        filled: true,
        contentPadding: EdgeInsets.symmetric(vertical: 20.w),
        border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10.sp)), borderSide: BorderSide.none),
      ),
      initialCountryCode: 'EG',
      onChanged: (phone) => debugPrint(phone.completeNumber),
    ),
  ],
);
