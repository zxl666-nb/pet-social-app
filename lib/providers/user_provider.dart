import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pet_social_app/services/firebase_service.dart';

class UserProvider extends ChangeNotifier {
  Map<String, dynamic> _userInfo = {};
  bool _isLoggedIn = false;
  bool _isLoading = false;
  
  // 初始化时加载用户信息
  Future<void> initialize() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId');
      if (userId != null) {
        await login(userId);
      }
    } catch (e) {
      print('Initialize user failed: $e');
    }
  }

  Map<String, dynamic> get userInfo => _userInfo;
  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;

  Future<void> login(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final userDoc = await FirebaseService.getUser(userId);
      if (userDoc != null && userDoc.exists) {
        _userInfo = userDoc.data() as Map<String, dynamic>;
        _isLoggedIn = true;
        
        // 保存登录状态到SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('userId', userId);
      }
    } catch (e) {
      print('Login failed: $e');
      _isLoggedIn = false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register(Map<String, dynamic> userData) async {
    _isLoading = true;
    notifyListeners();

    try {
      // 模拟注册成功，不依赖Firebase
      _userInfo = userData;
      _isLoggedIn = true;
      print('注册成功');
      
      // 保存登录状态到SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      final userId = userData['id'] ?? DateTime.now().millisecondsSinceEpoch.toString();
      await prefs.setString('userId', userId);
    } catch (e) {
      print('Registration failed: $e');
      // 注册失败，不设置登录状态
      _isLoggedIn = false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateUserInfo(Map<String, dynamic> updates) async {
    _isLoading = true;
    notifyListeners();

    try {
      String userId = _userInfo['id'];
      await FirebaseService.updateUser(userId, updates);
      _userInfo.addAll(updates);
    } catch (e) {
      print('Update failed: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void logout() {
    _userInfo = {};
    _isLoggedIn = false;
    notifyListeners();
  }
}
