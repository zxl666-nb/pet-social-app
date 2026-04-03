import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  int _selectedCategory = 0;
  List<String> _categories = ['全部', '宠圈', '知识', '宠友', '商品'];
  TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  // 模拟搜索数据
  List<Map<String, dynamic>> _allDynamics = [
    {'keyword': '金毛', 'avatar': 'https://picsum.photos/200/200?random=10', 'username': '宠物爱好者', 'petType': '金毛', 'content': '我家金毛太黏人了，走到哪跟到哪，你们的狗狗也是这样吗？', 'image': 'https://picsum.photos/400/300?random=20', 'likes': 128, 'comments': 32},
    {'keyword': '猫咪', 'avatar': 'https://picsum.photos/200/200?random=11', 'username': '猫咪控', 'petType': '猫咪', 'content': '今天带猫咪去打疫苗了，它表现得很勇敢！', 'image': 'https://picsum.photos/400/300?random=21', 'likes': 89, 'comments': 15},
  ];
  
  List<Map<String, dynamic>> _allKnowledge = [
    {'keyword': '金毛', 'title': '金毛犬的日常护理指南', 'content': '金毛犬是非常受欢迎的宠物犬种，本文介绍金毛的日常护理方法...', 'views': '1280', 'likes': '45'},
    {'keyword': '猫咪', 'title': '如何让猫咪爱上喝水？', 'content': '猫咪不爱喝水是常见问题，长期缺水会导致泌尿系统疾病...', 'views': '960', 'likes': '32'},
  ];
  
  List<Map<String, dynamic>> _allFriends = [
    {'keyword': '金毛', 'avatar': 'https://picsum.photos/200/200?random=30', 'username': '狗狗达人', 'bio': '家有金毛和拉布拉多'},
    {'keyword': '猫咪', 'avatar': 'https://picsum.photos/200/200?random=31', 'username': '猫咪控', 'bio': '两只英短的主人'},
  ];
  
  List<Map<String, dynamic>> _allGoods = [
    {'keyword': '狗粮', 'image': 'https://picsum.photos/200/200?random=40', 'name': '宠物专用狗粮 天然无添加', 'price': 128.00, 'sales': 1256},
    {'keyword': '猫粮', 'image': 'https://picsum.photos/200/200?random=41', 'name': '进口猫粮 营养配方', 'price': 258.00, 'sales': 567},
  ];
  
  List<Map<String, dynamic>> get _filteredDynamics {
    String keyword = _searchController.text.toLowerCase();
    return _allDynamics.where((dynamic) {
      return dynamic['content'].toString().contains(keyword) ||
        dynamic['petType'].toString().contains(keyword);
    }).toList();
  }
  
  List<Map<String, dynamic>> get _filteredKnowledge {
    String keyword = _searchController.text.toLowerCase();
    return _allKnowledge.where((knowledge) {
      return knowledge['title'].toString().contains(keyword) ||
          knowledge['content'].toString().contains(keyword);
    }).toList();
  }
  
  List<Map<String, dynamic>> get _filteredFriends {
    String keyword = _searchController.text.toLowerCase();
    return _allFriends.where((friend) {
      return friend['username'].toString().contains(keyword) ||
        friend['bio'].toString().contains(keyword);
    }).toList();
  }
  
  List<Map<String, dynamic>> get _filteredGoods {
    String keyword = _searchController.text.toLowerCase();
    return _allGoods.where((goods) {
      return goods['name'].toString().contains(keyword) ||
        goods['keyword'].toString().contains(keyword);
    }).toList();
  }
  
  bool get _hasResults {
    return _filteredDynamics.isNotEmpty || 
        _filteredKnowledge.isNotEmpty || 
        _filteredFriends.isNotEmpty || 
        _filteredGoods.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Column(
        children: [
          // 顶部搜索栏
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
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Icon(FontAwesomeIcons.search.asIconData, color: const Color(0xFF999999), size: 16),
                        ),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: '搜索宠圈 / 知识 / 宠友',
                              hintStyle: TextStyle(color: const Color(0xFF999999), fontSize: 14),
                            ),
                            onChanged: (value) {
                              setState(() {});
                            },
                            onSubmitted: (value) {
                              setState(() {
                                _isSearching = true;
                              });
                            },
                          ),
                        ),
                        if (_searchController.text.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              _searchController.clear();
                              setState(() {
                                _isSearching = false;
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              child: Icon(FontAwesomeIcons.times.asIconData, color: const Color(0xFF999999), size: 18),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // 搜索分类标签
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
          // 内容区域
          Expanded(
            child: _isSearching ? _buildSearchResults() : _buildSearchSuggestions(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSuggestions() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // 热门搜索
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('热门搜索', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _buildHotTag('金毛犬'),
                    _buildHotTag('猫咪领养'),
                    _buildHotTag('宠物医院'),
                    _buildHotTag('宠物用品'),
                    _buildHotTag('狗狗训练'),
                    _buildHotTag('宠物美容'),
                  ],
                ),
              ],
            ),
          ),
          // 历史搜索
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('历史搜索', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                const SizedBox(height: 12),
                Column(
                  children: [
                    _buildHistoryItem('金毛犬'),
                    _buildHistoryItem('宠物用品'),
                    _buildHistoryItem('宠物医院'),
                    _buildHistoryItem('狗狗训练'),
                    _buildHistoryItem('宠物美容'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    if (!_hasResults) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(FontAwesomeIcons.search.asIconData, size: 64, color: Color(0xFFCCCCCC)),
            SizedBox(height: 16),
            Text('搜索无结果', style: TextStyle(fontSize: 18, color: Color(0xFF999999))),
            SizedBox(height: 8),
            Text('换一个搜搜吧', style: TextStyle(fontSize: 14, color: Color(0xFFCCCCCC))),
            SizedBox(height: 24),
            GestureDetector(
              onTap: () {
                _searchController.clear();
                setState(() {
                  _isSearching = false;
                });
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: Color(0xFFFF6B81),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('清空搜索', style: TextStyle(color: Colors.white, fontSize: 14)),
              ),
            ),
          ],
        ),
      );
    }
    
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('搜索结果', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
            const SizedBox(height: 16),
            
            // 动态结果
            if (_selectedCategory == 0 || _selectedCategory == 1)
              if (_filteredDynamics.isNotEmpty)
                Column(
                  children: [
                    Text('宠圈', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                    const SizedBox(height: 12),
                    ...List.generate(_filteredDynamics.length, (index) {
                      return Column(
                        children: [
                          _buildDynamicResult(_filteredDynamics[index]),
                          SizedBox(height: 12),
                        ],
                      );
                    }),
                  ]
                )
              else
                Container(
                  padding: EdgeInsets.all(16),
                  color: Colors.grey.shade50,
                  child: Text('暂无相关动态', style: TextStyle(color: Color(0xFF999999))),
                ),
            
            // 知识结果
            if (_selectedCategory == 0 || _selectedCategory == 2)
              if (_filteredKnowledge.isNotEmpty)
                Column(
                  children: [
                    Text('知识', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                    const SizedBox(height: 12),
                    ...List.generate(_filteredKnowledge.length, (index) {
                      return _buildKnowledgeResult(_filteredKnowledge[index]);
                    }),
                    SizedBox(height: 16),
                  ],
                )
              else
                Container(
                  padding: EdgeInsets.all(16),
                  color: Colors.grey.shade50,
                  child: Text('暂无相关知识', style: TextStyle(color: Color(0xFF999999))),
                ),
            
            // 宠友结果
            if (_selectedCategory == 0 || _selectedCategory == 3)
              if (_filteredFriends.isNotEmpty)
                Column(
                  children: [
                    Text('宠友', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                    const SizedBox(height: 12),
                    ...List.generate(_filteredFriends.length, (index) {
                      return _buildFriendResult(_filteredFriends[index]);
                    }),
                    SizedBox(height: 16),
                  ],
                )
              else
                Container(
                  padding: EdgeInsets.all(16),
                  color: Colors.grey.shade50,
                  child: Text('暂无相关宠友', style: TextStyle(color: Color(0xFF999999))),
                ),
            
            // 商品结果
            if (_selectedCategory == 0 || _selectedCategory == 4)
              if (_filteredGoods.isNotEmpty)
                Column(
                  children: [
                    Text('商品', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                    const SizedBox(height: 12),
                    ...List.generate(_filteredGoods.length, (index) {
                      return _buildGoodsResult(_filteredGoods[index]);
                    }),
                    SizedBox(height: 16),
                  ],
                )
              else
                Container(
                  padding: EdgeInsets.all(16),
                  color: Colors.grey.shade50,
                  child: Text('暂无相关商品', style: TextStyle(color: Color(0xFF999999))),
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildHotTag(String text) {
    return GestureDetector(
      onTap: () {
        _searchController.text = text;
        setState(() {
          _isSearching = true;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(text, style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
      ),
    );
  }

  Widget _buildHistoryItem(String text) {
    return GestureDetector(
      onTap: () {
        _searchController.text = text;
        setState(() {
          _isSearching = true;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0))),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text, style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
            GestureDetector(
              onTap: () {
                // 删除历史记录
              },
              child: Icon(FontAwesomeIcons.trash.asIconData, size: 18, color: Color(0xFF999999)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDynamicResult(Map<String, dynamic> dynamic) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/dynamic/detail');
      },
      child: Container(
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(dynamic['avatar']),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(dynamic['username'], style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF333333))),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(dynamic['petType'], style: TextStyle(fontSize: 12, color: Colors.blue.shade500)),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(dynamic['content'], style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
            const SizedBox(height: 12),
            Image.network(dynamic['image'], width: double.infinity, fit: BoxFit.cover),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(FontAwesomeIcons.heart.asIconData, size: 16, color: Color(0xFF999999)),
                const SizedBox(width: 4),
                Text('${dynamic['likes']}', style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
                const SizedBox(width: 16),
                Icon(FontAwesomeIcons.comment.asIconData, size: 16, color: Color(0xFF999999)),
                const SizedBox(width: 4),
                Text('${dynamic['comments']}', style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKnowledgeResult(Map<String, dynamic> knowledge) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/knowledge/detail');
      },
      child: Container(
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(knowledge['title'], style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
            const SizedBox(height: 8),
            Text(knowledge['content'], style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(FontAwesomeIcons.eye.asIconData, size: 14, color: Color(0xFF999999)),
                const SizedBox(width: 4),
                Text(knowledge['views'], style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
                const SizedBox(width: 16),
                Icon(FontAwesomeIcons.heart.asIconData, size: 14, color: Color(0xFF999999)),
                const SizedBox(width: 4),
                Text(knowledge['likes'], style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFriendResult(Map<String, dynamic> friend) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/friend/home');
      },
      child: Container(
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
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(friend['avatar']),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(friend['username'], style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF333333))),
                  const SizedBox(height: 4),
                  Text(friend['bio'], style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Color(0xFFFF6B81),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text('关注', style: TextStyle(fontSize: 12, color: Colors.white)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoodsResult(Map<String, dynamic> goods) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/goods/detail');
      },
      child: Container(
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
            Image.network(goods['image'], width: 80, height: 80, fit: BoxFit.cover),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(goods['name'], style: TextStyle(fontSize: 14, color: Color(0xFF333333)), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Text('¥${goods['price'].toStringAsFixed(2)}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
                  const SizedBox(height: 4),
                  Text('销量: ${goods['sales']}', style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
