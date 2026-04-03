import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({super.key});

  @override
  _PrivacySettingsScreenState createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  bool _showOnlineStatus = true;
  bool _allowNearbySearch = true;
  bool _allowMessageRequest = true;
  bool _allowComment = true;
  bool _allowShare = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('隐私设置'),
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
            // 基本隐私设置
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  _buildSettingItem(
                    '展示在线状态',
                    _showOnlineStatus,
                    (value) {
                      setState(() {
                        _showOnlineStatus = value;
                      });
                    },
                  ),
                  _buildSettingItem(
                    '允许附近的人搜索到我',
                    _allowNearbySearch,
                    (value) {
                      setState(() {
                        _allowNearbySearch = value;
                      });
                    },
                  ),
                  _buildSettingItem(
                    '允许陌生人发消息',
                    _allowMessageRequest,
                    (value) {
                      setState(() {
                        _allowMessageRequest = value;
                      });
                    },
                  ),
                ],
              ),
            ),

            // 内容隐私设置
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  _buildSettingItem(
                    '允许评论我的动态',
                    _allowComment,
                    (value) {
                      setState(() {
                        _allowComment = value;
                      });
                    },
                  ),
                  _buildSettingItem(
                    '允许分享我的动态',
                    _allowShare,
                    (value) {
                      setState(() {
                        _allowShare = value;
                      });
                    },
                  ),
                ],
              ),
            ),

            // 隐私保护
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  _buildNavigationItem('黑名单管理', '/settings/privacy/blacklist'),
                  _buildNavigationItem('隐私政策', '/settings/privacy_policy'),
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
