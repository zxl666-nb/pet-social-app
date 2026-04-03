import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('关于我们'),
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
            // 应用Logo和名称
            Container(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Color(0xFFFF6B81),
                    ),
                    child: Center(
                      child: Icon(Icons.pets, size: 60, color: Colors.white),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text('宠物社交', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  Text('版本 1.0.0', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                ],
              ),
            ),

            // 关于应用
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.white,
              child: Container(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('关于应用', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                    SizedBox(height: 8),
                    Text('宠物社交是一款专为宠物爱好者设计的社交应用，让您可以与其他宠物主人分享宠物的生活点滴，交流养宠经验，参加宠物相关活动。', 
                      style: TextStyle(fontSize: 14, color: Color(0xFF666666), height: 1.5)),
                    SizedBox(height: 8),
                    Text('我们致力于为宠物爱好者打造一个温馨、友好的社区，让每一位宠物主人都能找到志同道合的朋友。', 
                      style: TextStyle(fontSize: 14, color: Color(0xFF666666), height: 1.5)),
                  ],
                ),
              ),
            ),

            // 公司信息
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.white,
              child: Column(
                children: [
                  _buildInfoItem('公司名称', '宠物社交科技有限公司'),
                  _buildInfoItem('联系邮箱', 'contact@petsocial.com'),
                  _buildInfoItem('官方网站', 'www.petsocial.com'),
                  _buildInfoItem('服务热线', '400-123-4567'),
                ],
              ),
            ),

            // 其他信息
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.white,
              child: Column(
                children: [
                  _buildNavigationItem(context, '用户协议', '/settings/terms'),
                  _buildNavigationItem(context, '隐私政策', '/settings/privacy_policy'),
                  _buildNavigationItem(context, '检查更新', '/settings/check_update'),
                ],
              ),
            ),

            // 版权信息
            Container(
              margin: const EdgeInsets.symmetric(vertical: 40),
              child: Text('© 2024 宠物社交 保留所有权利', style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontSize: 16, color: Color(0xFF333333))),
          Expanded(
            child: Text(value, style: TextStyle(fontSize: 14, color: Color(0xFF666666)), textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationItem(BuildContext context, String title, String route) {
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
            Text(title, style: TextStyle(fontSize: 16, color: Color(0xFF333333))),
            Icon(FontAwesomeIcons.chevronRight.asIconData, size: 16, color: Color(0xFF999999)),
          ],
        ),
      ),
    );
  }
}
