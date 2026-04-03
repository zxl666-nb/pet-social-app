import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/colors.dart';
import 'package:pet_social_app/utils/extensions.dart';

class InterestSelectionScreen extends StatefulWidget {
  const InterestSelectionScreen({super.key});

  @override
  _InterestSelectionScreenState createState() => _InterestSelectionScreenState();
}

class _InterestSelectionScreenState extends State<InterestSelectionScreen> {
  List<Map<String, dynamic>> interests = [
    {'id': '1', 'title': '宠物医疗', 'icon': FontAwesomeIcons.stethoscope.asIconData, 'selected': false},
    {'id': '2', 'title': '宠物食品', 'icon': FontAwesomeIcons.bone.asIconData, 'selected': false},
    {'id': '3', 'title': '宠物用品', 'icon': FontAwesomeIcons.paw.asIconData, 'selected': false},
    {'id': '4', 'title': '宠物训练', 'icon': FontAwesomeIcons.graduationCap.asIconData, 'selected': false},
    {'id': '5', 'title': '宠物美容', 'icon': FontAwesomeIcons.scissors.asIconData, 'selected': false},
    {'id': '6', 'title': '宠物寄养', 'icon': FontAwesomeIcons.home.asIconData, 'selected': false},
    {'id': '7', 'title': '宠物配种', 'icon': FontAwesomeIcons.heart.asIconData, 'selected': false},
    {'id': '8', 'title': '宠物领养', 'icon': FontAwesomeIcons.handshake.asIconData, 'selected': false},
  ];

  List<Map<String, dynamic>> petBreeds = [
    {'id': '1', 'title': '狗狗', 'icon': FontAwesomeIcons.dog.asIconData, 'selected': false},
    {'id': '2', 'title': '猫咪', 'icon': FontAwesomeIcons.cat.asIconData, 'selected': false},
    {'id': '3', 'title': '兔子', 'icon': FontAwesomeIcons.carrot.asIconData, 'selected': false},
    {'id': '4', 'title': '仓鼠', 'icon': FontAwesomeIcons.mouse.asIconData, 'selected': false},
    {'id': '5', 'title': '鸟类', 'icon': FontAwesomeIcons.dove.asIconData, 'selected': false},
    {'id': '6', 'title': '水族', 'icon': FontAwesomeIcons.fish.asIconData, 'selected': false},
  ];

  void _toggleInterest(int index) {
    setState(() {
      interests[index]['selected'] = !interests[index]['selected'];
    });
  }

  void _togglePetBreed(int index) {
    setState(() {
      petBreeds[index]['selected'] = !petBreeds[index]['selected'];
    });
  }

  void _submit() {
    // 收集用户选择的兴趣
    List<String> selectedInterests = interests
        .where((interest) => interest['selected'])
        .map((interest) => interest['title'] as String)
        .toList();

    // 收集用户选择的宠物品种
    List<String> selectedBreeds = petBreeds
        .where((breed) => breed['selected'])
        .map((breed) => breed['title'] as String)
        .toList();

    // 保存用户兴趣偏好
    print('Selected interests: $selectedInterests');
    print('Selected breeds: $selectedBreeds');

    // 获取路由参数，判断是否为新用户
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    final isNewUser = args?['isNewUser'] ?? false;

    if (isNewUser) {
      // 新用户，显示完善信息提醒对话框
      _showCompleteProfileDialog();
    } else {
      // 老用户，直接跳转到首页
      Navigator.pushReplacementNamed(context, '/');
    }
  }

  void _showCompleteProfileDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(FontAwesomeIcons.circleCheck.asIconData, color: AppColors.primary),
              SizedBox(width: 8),
              Text('欢迎加入！'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('您已成功创建账户！'),
              SizedBox(height: 12),
              Text('为了获得更好的体验，建议您完善个人资料：', style: TextStyle(fontSize: 14)),
              SizedBox(height: 8),
              _buildTipItem('设置个性化头像'),
              _buildTipItem('填写个人简介'),
              _buildTipItem('添加您的宠物信息'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                // 跳过，直接跳转到首页
                Navigator.of(context).pop();
                Navigator.pushReplacementNamed(context, '/');
              },
              child: Text('稍后再说', style: TextStyle(color: AppColors.textSecondary)),
            ),
            ElevatedButton(
              onPressed: () {
                // 去完善信息
                Navigator.of(context).pop();
                // 跳转到个人资料编辑页面
                Navigator.pushReplacementNamed(context, '/profile/edit');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
              ),
              child: Text('去完善信息', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTipItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(FontAwesomeIcons.check.asIconData, size: 12, color: AppColors.primary),
          SizedBox(width: 8),
          Text(text, style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('选择兴趣'),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 24),
                Text('欢迎加入宠物社交！', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text('选择你感兴趣的内容，我们将为你推荐相关动态', style: TextStyle(color: AppColors.textSecondary)),
                SizedBox(height: 32),

                // 兴趣模块选择
                Text('兴趣模块', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                SizedBox(height: 16),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1,
                  ),
                  itemCount: interests.length,
                  itemBuilder: (context, index) {
                    var interest = interests[index];
                    return GestureDetector(
                      onTap: () => _toggleInterest(index),
                      child: Container(
                        decoration: BoxDecoration(
                          color: interest['selected'] ? AppColors.primary : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(10),
                              blurRadius: 2,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(interest['icon'], size: 24, color: interest['selected'] ? Colors.white : AppColors.textSecondary),
                            SizedBox(height: 8),
                            Text(interest['title'], style: TextStyle(fontSize: 12, color: interest['selected'] ? Colors.white : AppColors.textPrimary), textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 32),

                // 宠物品种选择
                Text('宠物品种', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                SizedBox(height: 16),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.2,
                  ),
                  itemCount: petBreeds.length,
                  itemBuilder: (context, index) {
                    var breed = petBreeds[index];
                    return GestureDetector(
                      onTap: () => _togglePetBreed(index),
                      child: Container(
                        decoration: BoxDecoration(
                          color: breed['selected'] ? AppColors.primary : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(10),
                              blurRadius: 2,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(breed['icon'], size: 28, color: breed['selected'] ? Colors.white : AppColors.textSecondary),
                            SizedBox(height: 8),
                            Text(breed['title'], style: TextStyle(fontSize: 14, color: breed['selected'] ? Colors.white : AppColors.textPrimary), textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 48),

                // 确认按钮
                GestureDetector(
                  onTap: _submit,
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Center(
                      child: Text('完成', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
                    ),
                  ),
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}