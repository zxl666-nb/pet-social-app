import 'package:flutter/material.dart';
import 'package:pet_social_app/services/firebase_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MessageProvider extends ChangeNotifier {
  // 聊天消息数据
  Map<String, List<Map<String, dynamic>>> _chatMessages = {};
  
  // 消息列表数据
  List<Map<String, dynamic>> _messageList = [];
  
  bool _isLoading = false;

  // 获取消息列表
  List<Map<String, dynamic>> get messageList => _messageList;
  
  bool get isLoading => _isLoading;
  
  // 获取聊天消息
  List<Map<String, dynamic>> getChatMessages(String chatId) {
    return _chatMessages[chatId] ?? [];
  }

  // 加载消息列表
  Future<void> loadMessageList(String userId) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      // 从Firebase加载聊天列表
      // 这里简化处理，实际应该从Firestore获取聊天记录
      _messageList = [
        {'name': '宠物爱好者', 'message': '点赞了你的动态', 'time': '10:30', 'isRead': false, 'type': '互动消息', 'avatar': 'https://picsum.photos/200/200?random=501'},
        {'name': '宠物乐园', 'message': '你好，请问你家狗狗是什么品种？', 'time': '昨天', 'isRead': false, 'type': '聊天消息', 'avatar': 'https://picsum.photos/200/200?random=502'},
        {'name': '系统通知', 'message': '欢迎使用宠物社交App，祝您使用愉快！', 'time': '2天前', 'isRead': true, 'type': '系统通知', 'avatar': 'https://picsum.photos/200/200?random=503'},
        {'name': '宠友小明', 'message': '周末一起去公园遛狗吧！', 'time': '3天前', 'isRead': true, 'type': '聊天消息', 'avatar': 'https://picsum.photos/200/200?random=504'},
        {'name': '宠物医院', 'message': '宠聚活动 "狗狗运动会" 明天开始', 'time': '1周前', 'isRead': true, 'type': '活动提醒', 'avatar': 'https://picsum.photos/200/200?random=505'},
      ];
    } catch (e) {
      print('Error loading message list: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // 加载聊天消息
  Future<void> loadChatMessages(String chatId) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      // 从Firebase加载聊天消息
      final messages = await FirebaseService.getMessages(chatId);
      _chatMessages[chatId] = messages.map((doc) {
        final data = doc.data() as Map<String, dynamic>? ?? {};
        return {
          'id': doc.id,
          'text': doc['text'],
          'senderId': doc['senderId'],
          'timestamp': doc['timestamp'],
          ...data
        };
      }).cast<Map<String, dynamic>>().toList();
    } catch (e) {
      print('Error loading chat messages: $e');
      _chatMessages[chatId] = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // 添加聊天消息
  Future<void> addChatMessage(String chatId, Map<String, dynamic> message) async {
    try {
      // 发送消息到Firebase
      await FirebaseService.sendMessage(chatId, message);
      
      // 更新本地缓存
      if (!_chatMessages.containsKey(chatId)) {
        _chatMessages[chatId] = [];
      }
      _chatMessages[chatId]!.add(message);
      
      // 更新消息列表
      updateMessageList(chatId, message);
      
      notifyListeners();
    } catch (e) {
      print('Error adding chat message: $e');
    }
  }

  // 更新消息列表
  void updateMessageList(String chatId, Map<String, dynamic> message) {
    // 找到对应的消息并更新
    final index = _messageList.indexWhere((msg) => msg['type'] == '聊天消息' && msg['chatId'] == chatId);
    if (index != -1) {
      _messageList[index]['message'] = message['text'];
      _messageList[index]['time'] = formatTime(DateTime.now());
      _messageList[index]['isRead'] = false;
      // 移到列表顶部
      final updatedMsg = _messageList.removeAt(index);
      _messageList.insert(0, updatedMsg);
    } else {
      // 添加新的聊天消息到列表
      _messageList.insert(0, {
        'name': message['senderName'] ?? '未知用户',
        'message': message['text'],
        'time': formatTime(DateTime.now()),
        'isRead': false,
        'type': '聊天消息',
        'avatar': message['senderAvatar'] ?? 'https://picsum.photos/200/200?random=500',
        'chatId': chatId
      });
    }
  }

  // 更新消息状态为已读
  void markMessageAsRead(String name, String message) {
    final index = _messageList.indexWhere((msg) => msg['name'] == name && msg['message'] == message);
    if (index != -1) {
      _messageList[index]['isRead'] = true;
      notifyListeners();
    }
  }

  // 删除消息
  void deleteMessage(String name, String message) {
    _messageList.removeWhere((msg) => msg['name'] == name && msg['message'] == message);
    notifyListeners();
  }

  // 添加新消息到消息列表
  void addMessageToList(Map<String, dynamic> message) {
    _messageList.insert(0, message);
    notifyListeners();
  }

  // 格式化时间
  String formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);
    
    if (difference.inMinutes < 1) {
      return '刚刚';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}分钟前';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}小时前';
    } else if (difference.inDays == 1) {
      return '昨天';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}天前';
    } else {
      return '${time.month}月${time.day}日';
    }
  }
}
