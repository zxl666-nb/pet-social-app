import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';
import 'package:pet_social_app/screens/common/topic_detail_screen.dart';

class TopicListScreen extends StatefulWidget {
  const TopicListScreen({Key? key}) : super(key: key);

  @override
  _TopicListScreenState createState() => _TopicListScreenState();
}

class _TopicListScreenState extends State<TopicListScreen> {
  bool _showFilterDialog = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  // 顶部标题栏
                  Container(
                    padding: const EdgeInsets.all(16),
                    color: Colors.white,
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Icon(FontAwesomeIcons.arrowLeft.asIconData, size: 24, color: Color(0xFF666666)),
                        ),
                        Expanded(
                          child: Center(
                            child: Text('热门话题', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _showFilterDialog = true;
                            });
                          },
                          child: Icon(FontAwesomeIcons.filter.asIconData, size: 24, color: Color(0xFF666666)),
                        ),
                      ],
                    ),
                  ),
                  // 话题列表
                  Container(
                    margin: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _buildTopicItem('1', '# 春季宠物过敏预防', '1280人参与', '326条热议', 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=pet%20allergy%20prevention&image_size=landscape_16_9'),
                        const SizedBox(height: 16),
                        _buildTopicItem('2', '# 宠物训练技巧分享', '960人参与', '289条热议', 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=pet%20training%20tips&image_size=landscape_16_9'),
                        const SizedBox(height: 16),
                        _buildTopicItem('3', '# 宠物营养饮食指南', '750人参与', '215条热议', 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=pet%20nutrition%20diet&image_size=landscape_16_9'),
                        const SizedBox(height: 16),
                        _buildTopicItem('4', '# 宠物美容护理', '620人参与', '187条热议', 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=pet%20grooming&image_size=landscape_16_9'),
                        const SizedBox(height: 16),
                        _buildTopicItem('5', '# 宠物健康检查', '540人参与', '168条热议', 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=pet%20health%20check&image_size=landscape_16_9'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 100), // 为底部导航栏留出空间
                ],
              ),
            ),
            
            // 筛选弹窗
            if (_showFilterDialog)
              GestureDetector(
                onTap: () {
                  setState(() {
                    _showFilterDialog = false;
                  });
                },
                child: Container(
                  color: Colors.black.withOpacity(0.5),
                  child: Center(
                    child: GestureDetector(
                      onTap: (() {}),
                      child: Container(
                        width: 300,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('筛选', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                            const SizedBox(height: 16),
                            
                            // 宠物品种
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('宠物品种', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Color(0xFFF0F0F0)),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: DropdownButton<String>(
                                    value: 'all',
                                    isExpanded: true,
                                    underline: Container(),
                                    items: [
                                      DropdownMenuItem(value: 'all', child: Text('全部')),
                                      DropdownMenuItem(value: 'dog', child: Text('狗狗')),
                                      DropdownMenuItem(value: 'cat', child: Text('猫咪')),
                                      DropdownMenuItem(value: 'other', child: Text('其他')),
                                    ],
                                    onChanged: (value) {},
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            
                            // 话题类型
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('话题类型', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    _buildCheckbox('健康'),
                                    const SizedBox(width: 16),
                                    _buildCheckbox('训练'),
                                    const SizedBox(width: 16),
                                    _buildCheckbox('饮食'),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    _buildCheckbox('美容'),
                                    const SizedBox(width: 16),
                                    _buildCheckbox('活动'),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            
                            // 按钮
                            Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _showFilterDialog = false;
                                      });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Color(0xFFFF6B81)),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Center(
                                        child: Text('重置', style: TextStyle(fontSize: 16, color: Color(0xFFFF6B81))),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _showFilterDialog = false;
                                      });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      decoration: BoxDecoration(
                                        color: Color(0xFFFF6B81),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Center(
                                        child: Text('确认', style: TextStyle(fontSize: 16, color: Colors.white)),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopicItem(String rank, String title, String participants, String comments, String imageUrl) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TopicDetailScreen(topicTitle: title),
          ),
        );
      },
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 2,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 80,
              height: 80,
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF333333))),
                    Row(
                      children: [
                        Icon(FontAwesomeIcons.users.asIconData, size: 12, color: Color(0xFF999999)),
                        const SizedBox(width: 4),
                        Text(participants, style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
                        const SizedBox(width: 16),
                        Icon(FontAwesomeIcons.comment.asIconData, size: 12, color: Color(0xFF999999)),
                        const SizedBox(width: 4),
                        Text(comments, style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text('热门', style: TextStyle(fontSize: 12, color: Color(0xFF666666))),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckbox(String label) {
    return Row(
      children: [
        Checkbox(value: false, onChanged: (value) {}),
        Text(label, style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
      ],
    );
  }
}
