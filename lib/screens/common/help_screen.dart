import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  _HelpScreenState createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  List<Map<String, dynamic>> _faqItems = [
    {
      'question': '如何注册账号？',
      'answer': '您可以通过手机号注册，或者使用微信、QQ一键登录。注册成功后，您需要选择感兴趣的宠物类型，以便我们为您推荐相关内容。',
      'expanded': false,
    },
    {
      'question': '如何发布动态？',
      'answer': '在首页点击底部的发布按钮，选择发布类型，上传照片或视频，添加文字描述，然后点击发布即可。',
      'expanded': false,
    },
    {
      'question': '如何添加好友？',
      'answer': '您可以通过搜索用户昵称或ID，或者在附近的人页面发现并添加好友。也可以通过扫描对方的二维码添加好友。',
      'expanded': false,
    },
    {
      'question': '如何管理我的宠物信息？',
      'answer': '在个人中心页面，点击"我的宠物"，然后可以添加、编辑或删除宠物信息，包括宠物的姓名、品种、年龄等详细信息。',
      'expanded': false,
    },
    {
      'question': '如何参加宠物活动？',
      'answer': '在活动页面浏览最新的宠物活动，点击感兴趣的活动，然后按照活动要求报名参加即可。',
      'expanded': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('帮助与反馈'),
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
            // 常见问题
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.white,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Text('常见问题', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  ),
                  ..._faqItems.map((item) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          item['expanded'] = !item['expanded'];
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(item['question'], style: TextStyle(fontSize: 16, color: Color(0xFF333333))),
                                Icon(
                                  item['expanded'] ? FontAwesomeIcons.chevronUp.asIconData : FontAwesomeIcons.chevronDown.asIconData,
                                  size: 16, color: Color(0xFF999999),
                                ),
                              ],
                            ),
                            if (item['expanded'])
                              Container(
                                margin: const EdgeInsets.only(top: 12),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(item['answer'], style: TextStyle(fontSize: 14, color: Color(0xFF666666), height: 1.5)),
                              ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),

            // 意见反馈
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.white,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Text('意见反馈', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Column(
                      children: [
                        TextField(
                          maxLines: 4,
                          decoration: InputDecoration(
                            hintText: '请输入您的意见或建议...',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: Colors.grey.shade200),
                            ),
                            contentPadding: EdgeInsets.all(12),
                          ),
                        ),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                // 提交反馈
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('反馈提交成功，感谢您的建议！')),
                                );
                              },
                              child: Text('提交', style: TextStyle(color: Colors.white)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFFF6B81),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 联系客服
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.white,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Text('联系客服', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  ),
                  _buildContactItem('在线客服', FontAwesomeIcons.headset.asIconData, () {
                    // 跳转到在线客服页面
                    Navigator.pushNamed(context, '/settings/help/online');
                  }),
                  _buildContactItem('客服电话', FontAwesomeIcons.phone.asIconData, () {
                    // 拨打电话
                    // 这里可以添加拨打电话的逻辑
                  }),
                  _buildContactItem('邮件咨询', FontAwesomeIcons.envelope.asIconData, () {
                    // 发送邮件
                    // 这里可以添加发送邮件的逻辑
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactItem(String title, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 20, color: Color(0xFF666666)),
            SizedBox(width: 12),
            Text(title, style: TextStyle(fontSize: 16, color: Color(0xFF333333))),
            Spacer(),
            Icon(FontAwesomeIcons.chevronRight.asIconData, size: 16, color: Color(0xFF999999)),
          ],
        ),
      ),
    );
  }
}
