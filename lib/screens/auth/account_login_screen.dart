import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/colors.dart';
import 'package:pet_social_app/utils/extensions.dart';

class AccountLoginScreen extends StatefulWidget {
  const AccountLoginScreen({super.key});

  @override
  _AccountLoginScreenState createState() => _AccountLoginScreenState();
}

class _AccountLoginScreenState extends State<AccountLoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('账户登录'),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Icon(FontAwesomeIcons.arrowLeft.asIconData),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 80),
                
                // 提示信息
                Container(
                  margin: const EdgeInsets.only(bottom: 48),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue.shade200),
                  ),
                  child: Text('暂不支持手机号和邮箱登录，请使用第三方账号登录', style: TextStyle(color: Colors.blue, fontSize: 14), textAlign: TextAlign.center),
                ),

                // 第三方登录方式
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('选择登录方式', style: TextStyle(color: AppColors.textSecondary, fontSize: 16)),
                  ],
                ),
                SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildThirdPartyLoginButton('微信', Icons.wechat, Color(0xFF07C160)),
                    SizedBox(width: 48),
                    _buildThirdPartyLoginButton('QQ', FontAwesomeIcons.qq.asIconData, Color(0xFF12B7F5)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildThirdPartyLoginButton(String title, IconData icon, Color color) {
    return GestureDetector(
      onTap: () {
        // 第三方登录逻辑
        // 检查账户是否已注册
        if (title == '微信') {
          _wechatLogin();
        } else if (title == 'QQ') {
          _qqLogin();
        }
      },
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(40),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(10),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Center(child: Icon(icon, size: 32, color: color)),
          ),
          const SizedBox(height: 12),
          Text(title, style: TextStyle(color: AppColors.textPrimary, fontSize: 14)),
        ],
      ),
    );
  }

  void _wechatLogin() {
    // 微信一键登录逻辑
    // 1. 调用微信SDK的登录接口
    // 2. 获取code
    // 3. 将code发送到服务器进行验证
    // 4. 服务器返回token和用户信息，以及是否是新用户
    // 5. 保存token和用户信息
    // 6. 如果是新用户，跳转到兴趣选择页面；否则跳转到首页
    
    // 模拟登录成功，假设是新用户（第一次登录）
    Navigator.pushReplacementNamed(context, '/interest/selection');
  }

  void _qqLogin() {
    // QQ一键登录逻辑
    // 1. 调用QQ SDK的登录接口
    // 2. 获取access_token和openid
    // 3. 将access_token和openid发送到服务器进行验证
    // 4. 服务器返回token和用户信息，以及是否是新用户
    // 5. 保存token和用户信息
    // 6. 如果是新用户，跳转到兴趣选择页面；否则跳转到首页
    
    // 模拟登录成功，假设是新用户（第一次登录）
    Navigator.pushReplacementNamed(context, '/interest/selection');
  }
}