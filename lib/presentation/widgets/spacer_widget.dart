import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeightSpacer extends StatelessWidget {
  final double? height;
  const HeightSpacer({super.key, this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height ?? 20.h);
  }
}

class WidthSpacer extends StatelessWidget {
  final double? width;
  const WidthSpacer({super.key, this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: width ?? 20.h);
  }
}
