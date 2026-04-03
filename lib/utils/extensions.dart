import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/material.dart';

// 为了兼容 IconData 类型，创建一个扩展方法
extension FaIconDataToIconData on FaIconData {
  IconData get asIconData => IconData(
        codePoint,
        fontFamily: fontFamily,
        fontPackage: fontPackage,
      );
}
