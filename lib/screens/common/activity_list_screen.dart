import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';
import 'package:pet_social_app/screens/common/publish_select_screen.dart';

class ActivityListScreen extends StatefulWidget {
  const ActivityListScreen({Key? key}) : super(key: key);

  @override
  _ActivityListScreenState createState() => _ActivityListScreenState();
}

class _ActivityListScreenState extends State<ActivityListScreen> {
  int _selectedCategory = 0;
  List<String> _categories = ['全部', '遛宠局', '领养日', '宠物比赛', '知识讲座'];
  bool _showFilterDialog = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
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
                          child: Text('宠聚活动', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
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
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/publish/select');
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Color(0xFFFF6B81),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text('发起活动', style: TextStyle(fontSize: 14, color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ),
                
                // 活动分类标签
                Container(
                  color: Colors.white,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _categories.map((category) {
                        int index = _categories.indexOf(category);
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedCategory = index;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            margin: const EdgeInsets.only(right: 8),
                            child: Text(category, style: TextStyle(
                              fontSize: 14,
                              color: _selectedCategory == index ? Color(0xFFFF6B81) : Color(0xFF666666),
                              fontWeight: _selectedCategory == index ? FontWeight.bold : FontWeight.normal,
                            )),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                
                // 活动列表
                Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                      margin: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _buildActivityItem(
                            '宠物运动会',
                            '2026-04-01 14:00',
                            '北京市朝阳区朝阳公园',
                            'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=pet%20sports%20event&image_size=landscape_16_9',
                            '56/100',
                            '宠物比赛',
                          ),
                          const SizedBox(height: 16),
                          _buildActivityItem(
                            '宠物相亲会',
                            '2026-04-08 10:00',
                            '上海市浦东新区世纪公园',
                            'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=pet%20dating%20event&image_size=landscape_16_9',
                            '32/80',
                            '领养日',
                          ),
                          const SizedBox(height: 16),
                          _buildActivityItem(
                            '宠物摄影展',
                            '2026-04-15 09:00',
                            '广州市天河区广州塔',
                            'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=pet%20photography%20exhibition&image_size=landscape_16_9',
                            '89/150',
                            '知识讲座',
                          ),
                          const SizedBox(height: 16),
                          _buildActivityItem(
                            '周末遛宠局',
                            '2026-04-20 15:00',
                            '深圳市南山区深圳湾公园',
                            'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=dog%20walking%20group&image_size=landscape_16_9',
                            '24/50',
                            '遛宠局',
                          ),
                          const SizedBox(height: 100), // 为底部导航栏留出空间
                        ],
                      ),
                    ),
                  ),
                ),
              ],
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
                            
                            // 距离
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('距离', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    _buildDistanceOption('3km'),
                                    const SizedBox(width: 12),
                                    _buildDistanceOption('5km'),
                                    const SizedBox(width: 12),
                                    _buildDistanceOption('10km'),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            
                            // 时间
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('时间', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    _buildTimeOption('近7天'),
                                    const SizedBox(width: 12),
                                    _buildTimeOption('近30天'),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            
                            // 活动类型
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('活动类型', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    _buildCheckbox('遛宠局'),
                                    const SizedBox(width: 16),
                                    _buildCheckbox('领养日'),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    _buildCheckbox('宠物比赛'),
                                    const SizedBox(width: 16),
                                    _buildCheckbox('知识讲座'),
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

  Widget _buildActivityItem(String title, String time, String location, String imageUrl, String participants, String type) {
    return GestureDetector(
      onTap: () {
        // 跳转到活动详情页
        Navigator.pushNamed(context, '/activity/detail', arguments: {'activityId': '1'});
      },
      child: Container(
        height: 120,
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
                        Icon(FontAwesomeIcons.calendar.asIconData, size: 12, color: Color(0xFF999999)),
                        const SizedBox(width: 4),
                        Text(time, style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(FontAwesomeIcons.mapMarker.asIconData, size: 12, color: Color(0xFF999999)),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(location, style: TextStyle(fontSize: 12, color: Color(0xFF999999)), maxLines: 1, overflow: TextOverflow.ellipsis),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('报名: $participants', style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(type, style: TextStyle(fontSize: 12, color: Color(0xFF666666))),
                        ),
                      ],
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

  Widget _buildDistanceOption(String distance) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFFF0F0F0)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(distance, style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
    );
  }

  Widget _buildTimeOption(String time) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFFF0F0F0)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(time, style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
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
