import 'package:flutter/material.dart';
import '../services/firebase_service.dart';

class ChatProvider extends ChangeNotifier {
  Map<String, List<Map<String, dynamic>>> _chatMessages = {};
  bool _isLoading = false;

  Map<String, List<Map<String, dynamic>>> get chatMessages => _chatMessages;
  bool get isLoading => _isLoading;

  Future<void> loadMessages(String chatId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final messageDocs = await FirebaseService.getMessages(chatId);
      List<Map<String, dynamic>> messages = [];
      
      if (messageDocs.isNotEmpty) {
        for (var doc in messageDocs) {
          final data = doc.data() as Map<String, dynamic>;
          messages.add({
            'text': data['text'] ?? '',
            'senderId': data['senderId'] ?? '',
            'receiverId': data['receiverId'] ?? '',
            'timestamp': data['timestamp'],
          });
        }
      } else {
        // 如果没有消息，使用模拟数据
        messages = [
          {
            'text': '你好！',
            'senderId': 'other_user',
            'receiverId': 'current_user',
            'timestamp': DateTime.now().subtract(Duration(minutes: 3)),
          },
          {
            'text': '你好，最近怎么样？',
            'senderId': 'current_user',
            'receiverId': 'other_user',
            'timestamp': DateTime.now().subtract(Duration(minutes: 2)),
          },
          {
            'text': '我很好，谢谢！',
            'senderId': 'other_user',
            'receiverId': 'current_user',
            'timestamp': DateTime.now().subtract(Duration(minutes: 1)),
          },
        ];
      }
      
      _chatMessages[chatId] = messages;
    } catch (e) {
      print('Load messages failed: $e');
      // 加载失败时使用模拟数据
      _chatMessages[chatId] = [
        {
          'text': '你好！',
          'senderId': 'other_user',
          'receiverId': 'current_user',
          'timestamp': DateTime.now().subtract(Duration(minutes: 3)),
        },
        {
          'text': '你好，最近怎么样？',
          'senderId': 'current_user',
          'receiverId': 'other_user',
          'timestamp': DateTime.now().subtract(Duration(minutes: 2)),
        },
        {
          'text': '我很好，谢谢！',
          'senderId': 'other_user',
          'receiverId': 'current_user',
          'timestamp': DateTime.now().subtract(Duration(minutes: 1)),
        },
      ];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> sendMessage(String chatId, Map<String, dynamic> messageData) async {
    try {
      // 保存消息到Firebase
      await FirebaseService.sendMessage(chatId, messageData);
      
      // 更新本地消息列表
      if (!_chatMessages.containsKey(chatId)) {
        _chatMessages[chatId] = [];
      }
      _chatMessages[chatId]!.add({
        ...messageData,
        'timestamp': DateTime.now(),
      });
      notifyListeners();
    } catch (e) {
      print('Send message failed: $e');
      // 发送失败时仍然更新本地消息列表
      if (!_chatMessages.containsKey(chatId)) {
        _chatMessages[chatId] = [];
      }
      _chatMessages[chatId]!.add({
        ...messageData,
        'timestamp': DateTime.now(),
      });
      notifyListeners();
    }
  }

  List<Map<String, dynamic>> getMessages(String chatId) {
    return _chatMessages[chatId] ?? [];
  }
}
