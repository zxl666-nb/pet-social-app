import 'package:flutter/material.dart';
import '../services/firebase_service.dart';

class BackgroundProvider extends ChangeNotifier {
  String? _appBackgroundImage;
  Map<String, String?> _chatBackgroundImages = {};
  bool _isLoading = false;
  String _userId = 'current_user'; // 默认用户ID，实际应用中应该从登录状态获取

  String? get appBackgroundImage => _appBackgroundImage;
  Map<String, String?> get chatBackgroundImages => _chatBackgroundImages;
  bool get isLoading => _isLoading;

  BackgroundProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    _isLoading = true;
    notifyListeners();

    try {
      // 从Firebase加载背景设置
      _appBackgroundImage = await FirebaseService.getAppBackground(_userId);
      
      // 加载聊天背景设置
      // 实际应用中可以从Firebase加载所有聊天背景
    } catch (e) {
      print('Load background settings failed: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> setAppBackgroundImage(String? imageUrl) async {
    _appBackgroundImage = imageUrl;
    notifyListeners();

    try {
      await FirebaseService.saveAppBackground(_userId, imageUrl);
    } catch (e) {
      print('Save app background failed: $e');
    }
  }

  Future<void> setChatBackgroundImage(String chatId, String? imageUrl) async {
    _chatBackgroundImages[chatId] = imageUrl;
    notifyListeners();

    try {
      await FirebaseService.saveChatBackground(_userId, chatId, imageUrl);
    } catch (e) {
      print('Save chat background failed: $e');
    }
  }

  String? getChatBackgroundImage(String chatId) {
    return _chatBackgroundImages[chatId];
  }

  // 设置用户ID
  void setUserId(String userId) {
    _userId = userId;
    _loadSettings();
  }
}
