import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  _NotificationSettingsScreenState createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  bool _messageNotification = true;
  bool _systemNotification = true;
  bool _activityNotification = true;
  bool _friendNotification = true;
  bool _commentNotification = true;
  bool _likeNotification = true;
  bool _sound = true;
  bool _vibration = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('通知设置'),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Icon(FontAwesomeIcons.arrowLeft.asIconData),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 通知类型
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  _buildSettingItem(
                    '消息通知',
                    _messageNotification,
                    (value) {
                      setState(() {
                        _messageNotification = value;
                      });
                    },
                  ),
                  _buildSettingItem(
                    '系统通知',
                    _systemNotification,
                    (value) {
                      setState(() {
                        _systemNotification = value;
                      });
                    },
                  ),
                  _buildSettingItem(
                    '活动通知',
                    _activityNotification,
                    (value) {
                      setState(() {
                        _activityNotification = value;
                      });
                    },
                  ),
                  _buildSettingItem(
                    '好友通知',
                    _friendNotification,
                    (value) {
                      setState(() {
                        _friendNotification = value;
                      });
                    },
                  ),
                  _buildSettingItem(
                    '评论通知',
                    _commentNotification,
                    (value) {
                      setState(() {
                        _commentNotification = value;
                      });
                    },
                  ),
                  _buildSettingItem(
                    '点赞通知',
                    _likeNotification,
                    (value) {
                      setState(() {
                        _likeNotification = value;
                      });
                    },
                  ),
                ],
              ),
            ),

            // 通知提醒方式
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  _buildSettingItem(
                    '声音',
                    _sound,
                    (value) {
                      setState(() {
                        _sound = value;
                      });
                    },
                  ),
                  _buildSettingItem(
                    '振动',
                    _vibration,
                    (value) {
                      setState(() {
                        _vibration = value;
                      });
                    },
                  ),
                ],
              ),
            ),

            // 通知管理
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  _buildNavigationItem('通知历史', '/settings/notification/history'),
                  _buildNavigationItem('免打扰时间', '/settings/notification/dnd'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem(String title, bool value, ValueChanged<bool> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontSize: 16)),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Theme.of(context).primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationItem(String title, String route) {
    return GestureDetector(
      onTap: () {
        if (route.isNotEmpty) {
          Navigator.pushNamed(context, route);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: TextStyle(fontSize: 16)),
            Icon(FontAwesomeIcons.chevronRight.asIconData, size: 16, color: Theme.of(context).textTheme.bodySmall?.color),
          ],
        ),
      ),
    );
  }
}
