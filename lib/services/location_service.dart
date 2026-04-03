import 'package:geolocator/geolocator.dart';

class LocationService {
  static Future<Position?> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // 检查位置服务是否启用
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return null;
    }

    // 检查位置权限
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return null;
    }

    // 获取当前位置
    return await Geolocator.getCurrentPosition();
  }

  static Future<String?> getAddressFromLatLng(double latitude, double longitude) async {
    // 这里可以集成地理编码服务，将经纬度转换为地址
    // 现在返回模拟地址
    return '北京市朝阳区';
  }
}
