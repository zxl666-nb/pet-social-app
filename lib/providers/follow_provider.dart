import 'package:flutter/material.dart';
import '../services/firebase_service.dart';

class FollowProvider extends ChangeNotifier {
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void> followUser(String currentUserId, String targetUserId) async {
    _isLoading = true;
    notifyListeners();
    try {
      await FirebaseService.followUser(currentUserId, targetUserId);
    } catch (e) {
      print('关注用户失败: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> unfollowUser(String currentUserId, String targetUserId) async {
    _isLoading = true;
    notifyListeners();
    try {
      await FirebaseService.unfollowUser(currentUserId, targetUserId);
    } catch (e) {
      print('取消关注用户失败: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> isFollowing(String currentUserId, String targetUserId) async {
    try {
      return await FirebaseService.isFollowing(currentUserId, targetUserId);
    } catch (e) {
      print('检查关注状态失败: $e');
      return false;
    }
  }

  Future<int> getFollowingCount(String userId) async {
    try {
      return await FirebaseService.getFollowingCount(userId);
    } catch (e) {
      print('获取关注数失败: $e');
      return 0;
    }
  }

  Future<int> getFollowersCount(String userId) async {
    try {
      return await FirebaseService.getFollowersCount(userId);
    } catch (e) {
      print('获取粉丝数失败: $e');
      return 0;
    }
  }

  Future<List<Map<String, dynamic>>> getFollowingList(String userId) async {
    try {
      var followingDocs = await FirebaseService.getFollowingList(userId);
      // 转换为Map列表
      return followingDocs.map((doc) {
        return {
          'id': doc.id,
          'name': '用户${doc.id.substring(0, 4)}', // 模拟用户名
          'avatar': 'https://picsum.photos/200/200?random=${doc.id.hashCode}', // 模拟头像
        };
      }).toList();
    } catch (e) {
      print('获取关注列表失败: $e');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> getFollowersList(String userId) async {
    try {
      var followersDocs = await FirebaseService.getFollowersList(userId);
      // 转换为Map列表
      return followersDocs.map((doc) {
        return {
          'id': doc.id,
          'name': '用户${doc.id.substring(0, 4)}', // 模拟用户名
          'avatar': 'https://picsum.photos/200/200?random=${doc.id.hashCode}', // 模拟头像
        };
      }).toList();
    } catch (e) {
      print('获取粉丝列表失败: $e');
      return [];
    }
  }
}
