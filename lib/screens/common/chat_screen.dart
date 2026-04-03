import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart' as provider;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pet_social_app/utils/extensions.dart';
import 'package:pet_social_app/services/firebase_service.dart';
import 'package:pet_social_app/providers/user_provider.dart';
import 'package:pet_social_app/providers/message_provider.dart';
import 'package:pet_social_app/providers/background_provider.dart';

class ChatScreen extends StatefulWidget {
  final String userName;
  final String userAvatar;

  const ChatScreen({super.key, required this.userName, required this.userAvatar});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  String _chatId = '';
  bool _isLoading = true;
  bool _showEmojiPicker = false;
  String _currentUserId = 'current_user'; // 默认用户ID
  String _otherUserId = 'other_user'; // 默认对方用户ID
  
  // 常用表情
  final List<String> _emojis = [
    '😀', '😃', '😄', '😁', '😆', '😅', '😂', '🤣',
    '😊', '😇', '🙂', '🙃', '😉', '😌', '😍', '🥰',
    '😘', '😗', '😙', '😚', '😋', '😛', '😝', '😜',
    '🤪', '🤨', '🧐', '🤓', '😎', '🤩', '🥳', '😏',
  ];

  @override
  void initState() {
    super.initState();
    _initializeChat();
  }

  Future<void> _initializeChat() async {
    // 立即设置加载状态
    setState(() {
      _isLoading = true;
    });
    
    // 添加超时处理，确保即使Firebase操作失败，页面也能正常显示
    Future.delayed(Duration(seconds: 5), () {
      if (_isLoading) {
        setState(() {
          _isLoading = false;
        });
      }
    });
    
    // 异步尝试初始化Firebase（不阻塞UI）
    Future.delayed(Duration.zero, () async {
      try {
        // 获取当前用户ID
        final userProvider = provider.Provider.of<UserProvider>(context, listen: false);
        _currentUserId = userProvider.userInfo['id'] ?? 'current_user';
        
        // 获取对方用户ID
        _otherUserId = 'other_user'; // 这里应该根据实际情况获取对方的用户ID
        
        // 确保有一个有效的chatId
        _chatId = '${_currentUserId}_${_otherUserId}';
        
        // 加载聊天消息
        final messageProvider = provider.Provider.of<MessageProvider>(context, listen: false);
        await messageProvider.loadChatMessages(_chatId);
      } catch (e) {
        print('Error initializing chat: $e');
        // 出错时确保有一个有效的chatId
        _chatId = 'default_chat';
        final messageProvider = provider.Provider.of<MessageProvider>(context, listen: false);
        await messageProvider.loadChatMessages(_chatId);
      } finally {
        // 结束加载状态，确保UI响应
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    });
  }



  String _formatTime(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime dateTime = timestamp.toDate();
      return '${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
    }
    return '00:00';
  }

  void _sendMessage() async {
    if (_messageController.text.isEmpty) return;
    
    try {
      // 创建消息数据
      final messageData = {
        'text': _messageController.text,
        'senderId': _currentUserId,
        'receiverId': _otherUserId,
        'senderName': '我',
        'senderAvatar': 'https://picsum.photos/200/200?random=1',
      };
      
      // 使用MessageProvider发送消息
      if (_chatId.isNotEmpty) {
        final messageProvider = provider.Provider.of<MessageProvider>(context, listen: false);
        await messageProvider.addChatMessage(_chatId, messageData);
      }
      
      // 清空输入框
      _messageController.clear();
      _showEmojiPicker = false; // 发送消息后关闭表情选择器
    } catch (e) {
      print('Error sending message: $e');
      // 发送失败时仍然清空输入框
      _messageController.clear();
      _showEmojiPicker = false;
    }
  }

  void _toggleEmojiPicker() {
    setState(() {
      _showEmojiPicker = !_showEmojiPicker;
    });
  }

  void _insertEmoji(String emoji) {
    setState(() {
      _messageController.text += emoji;
    });
  }

  void _showChatOptions(BuildContext context, BackgroundProvider backgroundProvider) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(FontAwesomeIcons.image.asIconData, color: Colors.grey.shade600),
                title: Text('设置聊天背景'),
                onTap: () {
                  Navigator.pop(context);
                  _showBackgroundOptions(context, backgroundProvider);
                },
              ),
              ListTile(
                leading: Icon(FontAwesomeIcons.user.asIconData, color: Colors.grey.shade600),
                title: Text('查看资料'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/friend/home');
                },
              ),
              ListTile(
                leading: Icon(FontAwesomeIcons.ban.asIconData, color: Colors.grey.shade600),
                title: Text('拉黑'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('已拉黑对方')),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showBackgroundOptions(BuildContext context, BackgroundProvider backgroundProvider) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('选择聊天背景', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  String backgroundUrl = 'https://picsum.photos/400/600?random=${100 + index}';
                  return GestureDetector(
                    onTap: () {
                      backgroundProvider.setChatBackgroundImage(_chatId, backgroundUrl);
                      Navigator.pop(context);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: NetworkImage(backgroundUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 16),
              ListTile(
                leading: Icon(FontAwesomeIcons.trash.asIconData, color: Colors.grey.shade600),
                title: Text('移除背景'),
                onTap: () {
                  backgroundProvider.setChatBackgroundImage(_chatId, null);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return provider.Consumer<BackgroundProvider>(
      builder: (context, backgroundProvider, child) {
        String? chatBackgroundImage = backgroundProvider.getChatBackgroundImage(_chatId);
        
        return Scaffold(
          body: Column(
            children: [
              // 顶部标题栏
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(FontAwesomeIcons.arrowLeft.asIconData, color: Colors.grey.shade600),
                      onPressed: () => Navigator.pop(context),
                    ),
                    SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/friend/home');
                      },
                      child: CircleAvatar(
                        backgroundImage: NetworkImage(widget.userAvatar),
                        radius: 20,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.userName, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                          Text('在线', style: TextStyle(fontSize: 12, color: Color(0xFF4CD964))),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(FontAwesomeIcons.ellipsisVertical.asIconData, color: Colors.grey.shade600),
                      onPressed: () {
                        // 显示更多选项，包括设置聊天背景
                        _showChatOptions(context, backgroundProvider);
                      },
                    ),
                  ],
                ),
              ),

              // 聊天内容
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(16),
                  child: Stack(
                    children: [
                      // 聊天背景图
                      if (chatBackgroundImage != null)
                        Positioned.fill(
                          child: Image.network(
                            chatBackgroundImage,
                            fit: BoxFit.cover,
                            color: Color.fromARGB(100, 255, 255, 255),
                            colorBlendMode: BlendMode.overlay,
                          ),
                        ),
                      // 聊天消息
                      _isLoading
                          ? Center(child: CircularProgressIndicator())
                          : provider.Consumer<MessageProvider>(
                              builder: (context, messageProvider, child) {
                                final messages = messageProvider.getChatMessages(_chatId);
                                return ListView.builder(
                                  itemCount: messages.length,
                                  itemBuilder: (context, index) {
                                    final message = messages[index];
                                    bool isSent = message['senderId'] == _currentUserId;
                                    String time = '';
                                    if (message['timestamp'] != null) {
                                      if (message['timestamp'] is Timestamp) {
                                        DateTime dateTime = message['timestamp'].toDate();
                                        time = '${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
                                      } else if (message['timestamp'] is DateTime) {
                                        DateTime dateTime = message['timestamp'];
                                        time = '${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
                                      }
                                    }
                                    return Container(
                                      margin: EdgeInsets.symmetric(vertical: 8),
                                      child: Row(
                                        mainAxisAlignment: isSent ? MainAxisAlignment.end : MainAxisAlignment.start,
                                        children: [
                                          if (!isSent)
                                            CircleAvatar(
                                              backgroundImage: NetworkImage(widget.userAvatar),
                                              radius: 16,
                                            ),
                                          SizedBox(width: 8),
                                          Container(
                                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                            decoration: BoxDecoration(
                                              color: isSent ? Color(0xFF007AFF) : Colors.white,
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(12),
                                                topRight: Radius.circular(12),
                                                bottomLeft: isSent ? Radius.circular(12) : Radius.circular(0),
                                                bottomRight: isSent ? Radius.circular(0) : Radius.circular(12),
                                              ),
                                            ),
                                            child: Column(
                                              crossAxisAlignment: isSent ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                                              children: [
                                                Text(message['text'], style: TextStyle(
                                                  color: isSent ? Colors.white : Colors.black,
                                                  fontSize: 14,
                                                )),
                                                SizedBox(height: 4),
                                                Text(time, style: TextStyle(
                                                  color: isSent ? Colors.white.withOpacity(0.7) : Colors.grey.shade500,
                                                  fontSize: 10,
                                                )),
                                              ],
                                            ),
                                          ),
                                          if (isSent)
                                            CircleAvatar(
                                              backgroundImage: NetworkImage('https://picsum.photos/200/200?random=1'),
                                              radius: 16,
                                            ),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                    ],
                  ),
                ),
              ),

              // 表情选择器
              if (_showEmojiPicker)
                Container(
                  height: 200,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(top: BorderSide(color: Colors.grey.shade200)),
                  ),
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 8,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                    ),
                    itemCount: _emojis.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () => _insertEmoji(_emojis[index]),
                        child: Text(
                          _emojis[index],
                          style: TextStyle(fontSize: 24),
                        ),
                      );
                    },
                  ),
                ),

              // 输入框
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: Colors.grey.shade200)),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(FontAwesomeIcons.smile.asIconData, color: Colors.grey.shade600),
                      onPressed: _toggleEmojiPicker,
                    ),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Color(0xFFF5F5F5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextField(
                          controller: _messageController,
                          decoration: InputDecoration(
                            hintText: '输入消息...',
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(FontAwesomeIcons.paperclip.asIconData, color: Colors.grey.shade600),
                      onPressed: () {
                        // 发送图片或文件
                      },
                    ),
                    IconButton(
                      icon: Icon(FontAwesomeIcons.paperPlane.asIconData, color: Color(0xFF007AFF)),
                      onPressed: _sendMessage,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}