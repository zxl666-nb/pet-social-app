import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class NearbyFriendsScreen extends StatefulWidget {
  const NearbyFriendsScreen({super.key});

  @override
  _NearbyFriendsScreenState createState() => _NearbyFriendsScreenState();
}

class _NearbyFriendsScreenState extends State<NearbyFriendsScreen> {
  int _selectedDistance = 1; // 0: 3km, 1: 5km, 2: 10km
  bool _showFilterPopup = false;
  bool _showWalkRequestPopup = false;
  
  // 模拟宠友数据
  final List<Map<String, dynamic>> _friends = [
    {
      'name': '宠友小王',
      'pet': '金毛 - 旺财',
      'avatar': 'https://picsum.photos/200/200?random=10',
      'isOnline': true,
      'distance': '2.5km'
    },
    {
      'name': '猫咪爱好者',
      'pet': '布偶猫 - 咪咪',
      'avatar': 'https://picsum.photos/200/200?random=11',
      'isOnline': true,
      'distance': '1.8km'
    },
    {
      'name': '资深铲屎官',
      'pet': '柯基 - 小短腿',
      'avatar': 'https://picsum.photos/200/200?random=12',
      'isOnline': false,
      'distance': '3.2km'
    },
    {
      'name': '宠物达人',
      'pet': '泰迪 - 豆豆',
      'avatar': 'https://picsum.photos/200/200?random=13',
      'isOnline': false,
      'distance': '4.5km'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            // 顶部导航栏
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
                      child: Text('附近宠友', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _showFilterPopup = true;
                      });
                    },
                    child: Icon(FontAwesomeIcons.filter.asIconData, size: 24, color: Color(0xFF666666)),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/ar/map');
                    },
                    child: Icon(FontAwesomeIcons.map.asIconData, size: 24, color: Color(0xFF666666)),
                  ),
                ],
              ),
            ),

            // 定位信息区
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(top: 8),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(FontAwesomeIcons.mapMarker.asIconData, size: 14, color: Color(0xFFFF6B81)),
                      const SizedBox(width: 8),
                      Text('北京市朝阳区望京SOHO', style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedDistance = 0;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: _selectedDistance == 0 ? Color(0xFFFF6B81) : Colors.transparent,
                              border: Border.all(color: Color(0xFFF0F0F0)),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text('3km', style: TextStyle(
                              fontSize: 14,
                              color: _selectedDistance == 0 ? Colors.white : Color(0xFF666666),
                            )),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedDistance = 1;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: _selectedDistance == 1 ? Color(0xFFFF6B81) : Colors.transparent,
                              border: Border.all(color: Color(0xFFF0F0F0)),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text('5km', style: TextStyle(
                              fontSize: 14,
                              color: _selectedDistance == 1 ? Colors.white : Color(0xFF666666),
                            )),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedDistance = 2;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: _selectedDistance == 2 ? Color(0xFFFF6B81) : Colors.transparent,
                              border: Border.all(color: Color(0xFFF0F0F0)),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text('10km', style: TextStyle(
                              fontSize: 14,
                              color: _selectedDistance == 2 ? Colors.white : Color(0xFF666666),
                            )),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 宠友列表
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _friends.length,
                itemBuilder: (context, index) {
                  final friend = _friends[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/friend/home');
                    },
                    child: Container(
                      height: 100,
                      margin: const EdgeInsets.only(top: 8),
                      padding: const EdgeInsets.all(16),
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
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, '/friend/home');
                            },
                            child: Stack(
                              children: [
                                CircleAvatar(
                                  radius: 20,
                                  backgroundImage: NetworkImage(friend['avatar']),
                                ),
                                if (friend['isOnline'])
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: Container(
                                      width: 8,
                                      height: 8,
                                      decoration: BoxDecoration(
                                        color: Color(0xFF4CD964),
                                        borderRadius: BorderRadius.circular(4),
                                        border: Border.all(color: Colors.white, width: 2),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pushNamed(context, '/friend/home');
                                  },
                                  child: Text(friend['name'], style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF333333))),
                                ),
                                const SizedBox(height: 4),
                                Text(friend['pet'], style: TextStyle(fontSize: 12, color: Color(0xFF666666))),
                                const SizedBox(height: 4),
                                Text(
                                  friend['isOnline'] ? '在线 · ${friend['distance']}' : friend['distance'],
                                  style: TextStyle(fontSize: 12, color: Color(0xFF999999)),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(context, '/chat', arguments: {
                                    'userName': friend['name'],
                                    'userAvatar': friend['avatar']
                                  });
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(right: 8),
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Color(0xFF007AFF)),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text('私信', style: TextStyle(
                                    color: Color(0xFF007AFF),
                                    fontSize: 12,
                                  )),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _showWalkRequestPopup = true;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Color(0xFFFF6B81)),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text('约遛宠', style: TextStyle(
                                    color: Color(0xFFFF6B81),
                                    fontSize: 12,
                                  )),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),

        // 筛选弹窗
        if (_showFilterPopup)
          GestureDetector(
            onTap: () {
              setState(() {
                _showFilterPopup = false;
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
                        
                        // 年龄
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('年龄', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Color(0xFFF0F0F0)),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: DropdownButton<String>(
                                      value: 'min',
                                      isExpanded: true,
                                      underline: Container(),
                                      items: [
                                        DropdownMenuItem(value: 'min', child: Text('最小')),
                                        DropdownMenuItem(value: '0', child: Text('0岁')),
                                        DropdownMenuItem(value: '1', child: Text('1岁')),
                                        DropdownMenuItem(value: '3', child: Text('3岁')),
                                        DropdownMenuItem(value: '5', child: Text('5岁')),
                                      ],
                                      onChanged: (value) {},
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Color(0xFFF0F0F0)),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: DropdownButton<String>(
                                      value: 'max',
                                      isExpanded: true,
                                      underline: Container(),
                                      items: [
                                        DropdownMenuItem(value: 'max', child: Text('最大')),
                                        DropdownMenuItem(value: '1', child: Text('1岁')),
                                        DropdownMenuItem(value: '3', child: Text('3岁')),
                                        DropdownMenuItem(value: '5', child: Text('5岁')),
                                        DropdownMenuItem(value: '10', child: Text('10岁+')),
                                      ],
                                      onChanged: (value) {},
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        
                        // 性别
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('性别', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                _buildRadioOption('全部', 'all'),
                                const SizedBox(width: 16),
                                _buildRadioOption('公', 'male'),
                                const SizedBox(width: 16),
                                _buildRadioOption('母', 'female'),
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
                                    _showFilterPopup = false;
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
                                    _showFilterPopup = false;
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
          
        // 遛宠邀约弹窗
        if (_showWalkRequestPopup)
          GestureDetector(
            onTap: () {
              setState(() {
                _showWalkRequestPopup = false;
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
                        Text('遛宠邀约', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                        const SizedBox(height: 16),
                        
                        // 时间选择
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('时间', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                border: Border.all(color: Color(0xFFF0F0F0)),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: TextField(
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: '选择时间',
                                  hintStyle: TextStyle(color: Color(0xFF999999)),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        
                        // 地点选择
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('地点', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                border: Border.all(color: Color(0xFFF0F0F0)),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: TextField(
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: '输入地点',
                                  hintStyle: TextStyle(color: Color(0xFF999999)),
                                ),
                              ),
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
                                    _showWalkRequestPopup = false;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Color(0xFFFF6B81)),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: Text('取消', style: TextStyle(fontSize: 16, color: Color(0xFFFF6B81))),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _showWalkRequestPopup = false;
                                  });
                                  // 发送邀约
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFFF6B81),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: Text('发送', style: TextStyle(fontSize: 16, color: Colors.white)),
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
    );
  }

  Widget _buildRadioOption(String label, String value) {
    return Row(
      children: [
        Radio(value: value, groupValue: 'all', onChanged: (value) {}),
        Text(label, style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
      ],
    );
  }
}