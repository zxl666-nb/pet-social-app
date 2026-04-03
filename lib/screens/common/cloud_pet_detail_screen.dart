import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class CloudPetDetailScreen extends StatefulWidget {
  const CloudPetDetailScreen({super.key});

  @override
  _CloudPetDetailScreenState createState() => _CloudPetDetailScreenState();
}

class _CloudPetDetailScreenState extends State<CloudPetDetailScreen> {
  @override
  Widget build(BuildContext context) {
    // 获取传入的宠物数据
    final pet = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ?? {
      'id': '1',
      'name': '小白',
      'breed': '拉布拉多',
      'age': '2岁',
      'avatar': 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=labrador%20dog%20white&image_size=square',
      'status': '健康',
      'lastFeed': '2小时前',
      'level': 5,
      'experience': 350,
      'nextLevel': 500,
      'mood': '开心',
      'hunger': 30,
      'energy': 70,
    };

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('宠物详情'),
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
            // 宠物信息
            Container(
              padding: const EdgeInsets.all(24),
              color: Colors.white,
              child: Column(
                children: [
                  // 宠物头像
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(60),
                      image: DecorationImage(
                        image: NetworkImage(pet['avatar']),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  // 宠物名称和品种
                  Text(pet['name'], style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  Text('${pet['breed']} · ${pet['age']}', style: TextStyle(fontSize: 16, color: Color(0xFF666666))),
                  SizedBox(height: 16),
                  // 宠物状态
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatusItem('状态', pet['status'], FontAwesomeIcons.heartbeat.asIconData),
                      _buildStatusItem('心情', pet['mood'], FontAwesomeIcons.smile.asIconData),
                      _buildStatusItem('饥饿度', '${pet['hunger']}%', FontAwesomeIcons.utensils.asIconData),
                      _buildStatusItem('精力', '${pet['energy']}%', FontAwesomeIcons.bolt.asIconData),
                    ],
                  ),
                ],
              ),
            ),

            // 成长值
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('成长值', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('等级: ${pet['level']}', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                      Text('经验值: ${pet['experience']}/${pet['nextLevel']}', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                    ],
                  ),
                  SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: pet['experience'] / pet['nextLevel'],
                    backgroundColor: Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF6B81)),
                  ),
                ],
              ),
            ),

            // 操作按钮
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildActionButton('喂养', FontAwesomeIcons.utensils.asIconData, Color(0xFFFF6B81), () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('已喂养 ${pet['name']}')),
                        );
                      }),
                      _buildActionButton('互动', FontAwesomeIcons.handSparkles.asIconData, Colors.blue, () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('已与 ${pet['name']} 互动')),
                        );
                      }),
                      _buildActionButton('清洁', FontAwesomeIcons.shower.asIconData, Colors.green, () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('已为 ${pet['name']} 清洁')),
                        );
                      }),
                      _buildActionButton('看病', FontAwesomeIcons.stethoscope.asIconData, Colors.purple, () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('已为 ${pet['name']} 检查健康')),
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),

            // 宠物日记
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('宠物日记', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  SizedBox(height: 12),
                  // 日记列表
                  _buildDiaryItem('今天', '${pet['name']} 今天很开心，吃了很多食物。'),
                  _buildDiaryItem('昨天', '带 ${pet['name']} 去公园散步，它玩得很兴奋。'),
                  _buildDiaryItem('前天', '${pet['name']} 学会了新技能，真聪明！'),
                ],
              ),
            ),

            // 宠物相册
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('宠物相册', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  SizedBox(height: 12),
                  // 相册网格
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: 6,
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          image: DecorationImage(
                            image: NetworkImage(pet['avatar']),
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusItem(String title, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 24, color: Color(0xFFFF6B81)),
        SizedBox(height: 8),
        Text(title, style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
        SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
      ],
    );
  }

  Widget _buildActionButton(String title, IconData icon, Color color, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: color.withOpacity(0.1),
            ),
            child: Center(
              child: Icon(icon, size: 24, color: color),
            ),
          ),
          SizedBox(height: 8),
          Text(title, style: TextStyle(fontSize: 12, color: Color(0xFF666666))),
        ],
      ),
    );
  }

  Widget _buildDiaryItem(String date, String content) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey.shade50,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(date, style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
          SizedBox(height: 4),
          Text(content, style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
        ],
      ),
    );
  }
}
