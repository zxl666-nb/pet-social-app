import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:pet_social_app/providers/user_provider.dart';
import 'package:pet_social_app/utils/extensions.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final isLoggedIn = userProvider.isLoggedIn;
    
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('设置'),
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
            // 账户设置
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  if (isLoggedIn)
                    _buildSettingItem(
                      context, 
                      FontAwesomeIcons.user.asIconData, 
                      '个人资料', 
                      '编辑个人信息',
                      '/profile/edit',
                    ),
                  if (!isLoggedIn)
                    _buildSettingItem(
                      context, 
                      FontAwesomeIcons.signInAlt.asIconData, 
                      '登录账号', 
                      '登录后使用更多功能',
                      '/login',
                    ),
                  _buildSettingItem(
                    context, 
                    FontAwesomeIcons.userLock.asIconData, 
                    '账户登录', 
                    '切换登录方式',
                    '/login/account',
                  ),
                  _buildSettingItem(
                    context, 
                    FontAwesomeIcons.users.asIconData, 
                    '切换账户', 
                    '管理多个账号',
                    '/login/switch',
                  ),
                  if (isLoggedIn)
                    _buildSettingItem(
                      context, 
                      FontAwesomeIcons.mapMarkerAlt.asIconData, 
                      '我的地址', 
                      '管理收货地址',
                      '/settings/address',
                    ),
                  if (isLoggedIn)
                    _buildSettingItem(
                      context, 
                      FontAwesomeIcons.paw.asIconData, 
                      '云养宠', 
                      '在线饲养虚拟宠物',
                      '/cloud/pet',
                    ),
                  if (isLoggedIn)
                    _buildSettingItem(
                      context, 
                      FontAwesomeIcons.lock.asIconData, 
                      '隐私设置', 
                      '管理隐私权限',
                      '/settings/privacy',
                    ),
                  _buildSettingItem(
                    context, 
                    FontAwesomeIcons.bell.asIconData, 
                    '通知设置', 
                    '管理通知偏好',
                    '/settings/notification',
                  ),
                ],
              ),
            ),
            
            // 应用设置
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.white,
              child: Column(
                children: [
                  _buildSettingItem(
                    context, 
                    FontAwesomeIcons.language.asIconData, 
                    '语言设置', 
                    '中文',
                    '/settings/language',
                  ),
                  _buildSettingItem(
                    context, 
                    FontAwesomeIcons.moon.asIconData, 
                    '主题设置', 
                    '浅色模式',
                    '/settings/theme',
                  ),
                  _buildSettingItem(
                    context, 
                    FontAwesomeIcons.image.asIconData, 
                    '背景设置', 
                    '设置应用和聊天背景',
                    '/settings/background',
                  ),
                  _buildSettingItem(
                    context, 
                    FontAwesomeIcons.download.asIconData, 
                    '下载设置', 
                    '管理下载内容',
                    '/settings/download',
                  ),
                ],
              ),
            ),
            
            // 关于
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.white,
              child: Column(
                children: [
                  _buildSettingItem(
                    context, 
                    FontAwesomeIcons.infoCircle.asIconData, 
                    '关于我们', 
                    '版本 1.0.0',
                    '/settings/about',
                  ),
                  _buildSettingItem(
                    context, 
                    FontAwesomeIcons.questionCircle.asIconData, 
                    '帮助与反馈', 
                    '常见问题',
                    '/settings/help',
                  ),
                  _buildSettingItem(
                    context, 
                    FontAwesomeIcons.shieldAlt.asIconData, 
                    '用户协议', 
                    '',
                    '/settings/terms',
                  ),
                  _buildSettingItem(
                    context, 
                    FontAwesomeIcons.fileContract.asIconData, 
                    '隐私政策', 
                    '',
                    '/settings/privacy_policy',
                  ),
                ],
              ),
            ),
            
            // 退出登录
            if (isLoggedIn)
              Container(
                margin: const EdgeInsets.symmetric(vertical: 24),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ElevatedButton(
                  onPressed: () {
                    // 退出登录逻辑
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('退出登录'),
                        content: Text('确定要退出登录吗？'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('取消'),
                          ),
                          TextButton(
                            onPressed: () {
                              // 执行退出登录
                              Navigator.pop(context);
                              // 跳转到切换账户页面，使用pushReplacementNamed确保导航成功
                              Navigator.pushReplacementNamed(context, '/login/switch');
                            },
                            child: Text('确定'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Text('退出登录', style: TextStyle(color: Colors.red)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.red,
                    side: BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    minimumSize: Size(double.infinity, 48),
                  ),
                ),
              ),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem(BuildContext context, IconData icon, String title, String subtitle, String route) {
    return GestureDetector(
      onTap: () {
        if (route.isNotEmpty) {
          Navigator.pushNamed(context, route);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 20, color: Theme.of(context).textTheme.bodyMedium?.color),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 16, color: Theme.of(context).textTheme.bodyLarge?.color)),
                  if (subtitle.isNotEmpty)
                    Text(subtitle, style: TextStyle(fontSize: 12, color: Theme.of(context).textTheme.bodySmall?.color)),
                ],
              ),
            ),
            Icon(FontAwesomeIcons.chevronRight.asIconData, size: 16, color: Theme.of(context).textTheme.bodySmall?.color),
          ],
        ),
      ),
    );
  }
}