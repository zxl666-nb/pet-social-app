import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:pet_social_app/screens/common/chat_screen.dart';
import 'package:pet_social_app/providers/message_provider.dart';
import 'package:pet_social_app/utils/extensions.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  _MessageScreenState createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  int _selectedTab = 0;
  List<String> _tabs = ['全部', '互动消息', '聊天消息', '系统通知', '活动提醒'];

  @override
  void initState() {
    super.initState();
    // 加载消息列表
    final messageProvider = Provider.of<MessageProvider>(context, listen: false);
    messageProvider.loadMessageList('currentUserId'); // 实际应该从UserProvider获取用户ID
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Column(
          children: [
            // 顶部标题栏
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: Center(
                      child: Text('消息', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      // 跳转到消息设置页
                      Navigator.pushNamed(context, '/settings/notification');
                    },
                    child: Icon(FontAwesomeIcons.gear.asIconData, size: 24, color: Color(0xFF666666)),
                  ),
                ],
              ),
            ),
            
            // 消息分类标签
            Container(
              color: Colors.white,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _tabs.map((tab) {
                    int index = _tabs.indexOf(tab);
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedTab = index;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        margin: const EdgeInsets.only(right: 8),
                        child: Column(
                          children: [
                            Text(tab, style: TextStyle(
                              fontSize: 14,
                              color: _selectedTab == index ? Color(0xFFFF6B81) : Color(0xFF666666),
                            )),
                            if (_selectedTab == index)
                              Container(
                                height: 2,
                                width: tab.length * 10,
                                color: Color(0xFFFF6B81),
                                margin: const EdgeInsets.only(top: 4),
                              ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            
            // 消息列表
            Expanded(
              child: Container(
                color: Colors.white,
                child: Consumer<MessageProvider>(
                  builder: (context, messageProvider, child) {
                    final allMessages = messageProvider.messageList;
                    final filteredMessages = _selectedTab == 0 ? allMessages : allMessages.where((msg) => msg['type'] == _tabs[_selectedTab]).toList();
                    
                    return filteredMessages.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(FontAwesomeIcons.commentDots.asIconData, size: 64, color: Color(0xFFCCCCCC)),
                                SizedBox(height: 16),
                                Text('暂无消息', style: TextStyle(fontSize: 16, color: Color(0xFF999999))),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: filteredMessages.length,
                            itemBuilder: (context, index) {
                              return _buildMessageItem(index, context, messageProvider, filteredMessages);
                            },
                          );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageItem(int index, BuildContext context, MessageProvider messageProvider, List<Map<String, dynamic>> filteredMessages) {
    final message = filteredMessages[index];
    String name = message['name'];
    String msg = message['message'];
    String time = message['time'];
    bool isRead = message['isRead'];
    String messageType = message['type'];
    String avatarUrl = message['avatar'];
    
    return GestureDetector(
      onTap: () {
        if (messageType == '聊天消息') {
          // 跳转到聊天页面
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatScreen(
                userName: name,
                userAvatar: avatarUrl,
              ),
            ),
          );
        } else if (messageType == '互动消息') {
          // 跳转到动态详情页
          Navigator.pushNamed(context, '/dynamic/detail');
        } else if (messageType == '活动提醒') {
          // 跳转到活动详情页
          Navigator.pushNamed(context, '/activity/list');
        }
      },
      onLongPress: () {
        // 弹出操作弹窗
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            content: Container(
              width: 120,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      // 标为已读
                      messageProvider.markMessageAsRead(name, msg);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text('标为已读', style: TextStyle(fontSize: 16)),
                    ),
                  ),
                  Divider(height: 1),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      // 删除消息
                      messageProvider.deleteMessage(name, msg);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text('删除', style: TextStyle(fontSize: 16, color: Colors.red)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      child: Container(
        height: 80,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0))),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/friend/home');
              },
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(avatarUrl),
                  ),
                  if (!isRead)
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF333333))),
                      Text(time, style: TextStyle(fontSize: 10, color: Color(0xFF999999))),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(msg, style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
