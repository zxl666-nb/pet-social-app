import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class PointsMallScreen extends StatefulWidget {
  const PointsMallScreen({super.key});

  @override
  _PointsMallScreenState createState() => _PointsMallScreenState();
}

class _PointsMallScreenState extends State<PointsMallScreen> {
  int _currentPoints = 1280;
  int _selectedCategory = 0;
  List<String> _categories = ['全部', '兑换商品', '积分任务', '幸运抽奖'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Column(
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
                  child: Text('积分商城', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                ),
              ),
              GestureDetector(
                onTap: () {
                  // 跳转到积分明细页面
                },
                child: Text('积分明细', style: TextStyle(fontSize: 14, color: Color(0xFF007AFF))),
              ),
            ],
          ),
        ),
        
        // 积分余额
        Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.only(top: 8),
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('我的积分', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                  const SizedBox(height: 4),
                  Text('$_currentPoints', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFFFF9500))),
                ],
              ),
              GestureDetector(
                onTap: () {
                  // 跳转到积分任务页面
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFF9C4),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text('赚积分', style: TextStyle(fontSize: 14, color: Color(0xFFFF9500))),
                ),
              ),
            ],
          ),
        ),
        
        // 分类标签
        Container(
          color: Colors.white,
          margin: const EdgeInsets.only(top: 8),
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
                    child: Column(
                      children: [
                        Text(category, style: TextStyle(
                          fontSize: 14,
                          color: _selectedCategory == index ? Color(0xFFFF9500) : Color(0xFF666666),
                        )),
                        if (_selectedCategory == index)
                          Container(
                            height: 2,
                            width: category.length * 10,
                            color: Color(0xFFFF9500),
                            margin: const EdgeInsets.only(top: 4),
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        
        // 商品列表
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemCount: 6,
            itemBuilder: (context, index) {
              return _buildPointsGoodsItem(index);
            },
          ),
        ),
      ],
      ),
    );
  }

  Widget _buildPointsGoodsItem(int index) {
    List<String> titles = [
      '宠物玩具球',
      '宠物粮食',
      '宠物牵引绳',
      '宠物项圈',
      '宠物梳子',
      '宠物零食',
    ];
    List<int> points = [800, 1200, 600, 400, 300, 200];
    List<String> images = [
      'https://picsum.photos/300/300?random=100',
      'https://picsum.photos/300/300?random=101',
      'https://picsum.photos/300/300?random=102',
      'https://picsum.photos/300/300?random=103',
      'https://picsum.photos/300/300?random=104',
      'https://picsum.photos/300/300?random=105',
    ];

    return GestureDetector(
      onTap: () {
        // 跳转到商品详情页
      },
      child: Container(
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                image: DecorationImage(
                  image: NetworkImage(images[index]),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(titles[index], style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${points[index]} 积分', style: TextStyle(fontSize: 14, color: Color(0xFFFF9500), fontWeight: FontWeight.bold)),
                      GestureDetector(
                        onTap: () {
                          // 兑换商品
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('兑换成功')),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Color(0xFFFF9500),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text('兑换', style: TextStyle(fontSize: 12, color: Colors.white)),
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
    );
  }
}
