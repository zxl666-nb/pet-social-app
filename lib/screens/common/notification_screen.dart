import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class NotificationItem {
  final IconData icon;
  final String title;
  final String content;
  final String time;
  bool isUnread;

  NotificationItem({
    required this.icon,
    required this.title,
    required this.content,
    required this.time,
    required this.isUnread,
  });
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<NotificationItem> _notifications = [
    NotificationItem(
      icon: FontAwesomeIcons.userPlus.asIconData,
      title: '新的关注',
      content: '宠友小王关注了你',
      time: '10分钟前',
      isUnread: true,
    ),
    NotificationItem(
      icon: FontAwesomeIcons.comment.asIconData,
      title: '新的评论',
      content: '猫咪爱好者评论了你的动态',
      time: '1小时前',
      isUnread: true,
    ),
    NotificationItem(
      icon: FontAwesomeIcons.heart.asIconData,
      title: '新的点赞',
      content: '资深铲屎官赞了你的动态',
      time: '2小时前',
      isUnread: false,
    ),
    NotificationItem(
      icon: FontAwesomeIcons.bell.asIconData,
      title: '系统通知',
      content: '您的宠物保险即将到期，请注意续保',
      time: '昨天',
      isUnread: false,
    ),
    NotificationItem(
      icon: FontAwesomeIcons.shoppingBag.asIconData,
      title: '订单通知',
      content: '您的宠物粮订单已发货',
      time: '2天前',
      isUnread: false,
    ),
  ];

  void _markAllAsRead() {
    setState(() {
      for (var notification in _notifications) {
        notification.isUnread = false;
      }
    });
  }

  void _markAsRead(int index) {
    setState(() {
      _notifications[index].isUnread = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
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
              Text('通知', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              Spacer(),
              GestureDetector(
                onTap: _markAllAsRead,
                child: Text('全部已读', style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF007AFF),
                )),
              ),
            ],
          ),
        ),

        // 通知列表
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: _notifications.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  _markAsRead(index);
                },
                child: _buildNotificationItem(_notifications[index]),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationItem(NotificationItem item) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(24),
            ),
            alignment: Alignment.center,
            child: Icon(item.icon, color: Color(0xFF007AFF), size: 20),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(item.title, style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    )),
                    Text(item.time, style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                    )),
                  ],
                ),
                SizedBox(height: 4),
                Text(item.content, style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                )),
              ],
            ),
          ),
          if (item.isUnread) 
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
        ],
      ),
    );
  }
}
