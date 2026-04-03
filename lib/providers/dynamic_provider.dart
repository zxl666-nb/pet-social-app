import 'package:flutter/material.dart';
import 'package:pet_social_app/services/firebase_service.dart';

class DynamicProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _dynamics = [];
  bool _isLoading = false;

  List<Map<String, dynamic>> get dynamics => _dynamics;
  bool get isLoading => _isLoading;

  Future<void> loadDynamics() async {
    _isLoading = true;
    notifyListeners();

    try {
      final dynamicDocs = await FirebaseService.getDynamics();
      _dynamics = dynamicDocs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return data;
      }).toList();
      
      // 如果没有数据，添加一些模拟数据
      if (_dynamics.isEmpty) {
        _dynamics = [
          {
            'id': '1',
            'avatar': 'https://picsum.photos/id/1027/200/200',
            'username': '宠物爱好者',
            'petType': '金毛',
            'petTypeColor': const Color(0xFFF5F5DC),
            'petTypeTextColor': const Color(0xFF8B4513),
            'content': '今天带我的金毛去公园玩，它太开心了！',
            'images': ['https://picsum.photos/800/600?random=1'],
            'location': '中央公园',
            'likeCount': 45,
            'commentCount': 12,
            'isLiked': false,
            'isCollected': false,
            'createdAt': DateTime.now().subtract(Duration(hours: 2)),
          },
          {
            'id': '2',
            'avatar': 'https://picsum.photos/id/1062/200/200',
            'username': '猫咪控',
            'petType': '布偶猫',
            'petTypeColor': const Color(0xFFF0E68C),
            'petTypeTextColor': const Color(0xFF8B4513),
            'content': '我家布偶猫太粘人了，总是要我抱它！',
            'images': ['https://picsum.photos/800/600?random=2'],
            'location': '家里',
            'likeCount': 68,
            'commentCount': 23,
            'isLiked': true,
            'isCollected': false,
            'createdAt': DateTime.now().subtract(Duration(hours: 5)),
          },
          {
            'id': '3',
            'avatar': 'https://picsum.photos/id/1074/200/200',
            'username': '小狗子',
            'petType': '柯基',
            'petTypeColor': const Color(0xFFD2B48C),
            'petTypeTextColor': const Color(0xFF8B4513),
            'content': '柯基的短腿太可爱了，走路一摇一摆的！',
            'images': ['https://picsum.photos/800/600?random=3'],
            'location': '小区花园',
            'likeCount': 89,
            'commentCount': 34,
            'isLiked': false,
            'isCollected': true,
            'createdAt': DateTime.now().subtract(Duration(hours: 8)),
          },
        ];
      }
    } catch (e) {
      print('Load dynamics failed: $e');
      // 加载失败时，添加一些模拟数据
      _dynamics = [
        {
          'id': '1',
          'avatar': 'https://picsum.photos/id/1027/200/200',
          'username': '宠物爱好者',
          'petType': '金毛',
          'petTypeColor': const Color(0xFFF5F5DC),
          'petTypeTextColor': const Color(0xFF8B4513),
          'content': '今天带我的金毛去公园玩，它太开心了！',
          'images': ['https://picsum.photos/800/600?random=1'],
          'location': '中央公园',
          'likeCount': 45,
          'commentCount': 12,
          'isLiked': false,
          'isCollected': false,
          'createdAt': DateTime.now().subtract(Duration(hours: 2)),
        },
        {
          'id': '2',
          'avatar': 'https://picsum.photos/id/1062/200/200',
          'username': '猫咪控',
          'petType': '布偶猫',
          'petTypeColor': const Color(0xFFF0E68C),
          'petTypeTextColor': const Color(0xFF8B4513),
          'content': '我家布偶猫太粘人了，总是要我抱它！',
          'images': ['https://picsum.photos/800/600?random=2'],
          'location': '家里',
          'likeCount': 68,
          'commentCount': 23,
          'isLiked': true,
          'isCollected': false,
          'createdAt': DateTime.now().subtract(Duration(hours: 5)),
        },
        {
          'id': '3',
          'avatar': 'https://picsum.photos/id/1074/200/200',
          'username': '小狗子',
          'petType': '柯基',
          'petTypeColor': const Color(0xFFD2B48C),
          'petTypeTextColor': const Color(0xFF8B4513),
          'content': '柯基的短腿太可爱了，走路一摇一摆的！',
          'images': ['https://picsum.photos/800/600?random=3'],
          'location': '小区花园',
          'likeCount': 89,
          'commentCount': 34,
          'isLiked': false,
          'isCollected': true,
          'createdAt': DateTime.now().subtract(Duration(hours: 8)),
        },
      ];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addDynamic(Map<String, dynamic> dynamicData) async {
    _isLoading = true;
    notifyListeners();

    try {
      await FirebaseService.createDynamic(dynamicData);
      _dynamics.insert(0, dynamicData);
    } catch (e) {
      print('Add dynamic failed: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateDynamic(String dynamicId, Map<String, dynamic> updates) async {
    try {
      await FirebaseService.updateDynamic(dynamicId, updates);
      int index = _dynamics.indexWhere((dynamic) => dynamic['id'] == dynamicId);
      if (index != -1) {
        _dynamics[index].addAll(updates);
        notifyListeners();
      }
    } catch (e) {
      print('Update dynamic failed: $e');
    }
  }
}
