import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class CategoryGoodsScreen extends StatefulWidget {
  final String? category;
  
  const CategoryGoodsScreen({super.key, this.category});

  @override
  _CategoryGoodsScreenState createState() => _CategoryGoodsScreenState();
}

class _CategoryGoodsScreenState extends State<CategoryGoodsScreen> {
  int _selectedCategory = 0;
  int _selectedSort = 0;
  
  List<String> _categories = ['全部', '狗狗用品', '猫咪用品', '其他宠物'];
  List<String> _sorts = ['综合排序', '销量优先', '价格优先', '新品优先'];
  
  // 模拟商品数据
  List<Map<String, dynamic>> _allGoods = [
    {'name': '宠物专用狗粮 天然无添加', 'price': 128.00, 'sales': 1256, 'category': 1, 'image': 'https://picsum.photos/300/300?random=40'},
    {'name': '狗狗牵引绳 反光设计', 'price': 39.90, 'sales': 892, 'category': 1, 'image': 'https://picsum.photos/300/300?random=41'},
    {'name': '猫咪逗猫棒 羽毛款', 'price': 15.90, 'sales': 2341, 'category': 2, 'image': 'https://picsum.photos/300/300?random=42'},
    {'name': '猫粮 进口天然粮', 'price': 258.00, 'sales': 567, 'category': 2, 'image': 'https://picsum.photos/300/300?random=43'},
    {'name': '宠物玩具球 发光款', 'price': 29.90, 'sales': 1567, 'category': 0, 'image': 'https://picsum.photos/300/300?random=44'},
    {'name': '宠物梳子 按摩款', 'price': 45.00, 'sales': 789, 'category': 0, 'image': 'https://picsum.photos/300/300?random=45'},
    {'name': '仓鼠跑轮 静音款', 'price': 35.00, 'sales': 456, 'category': 3, 'image': 'https://picsum.photos/300/300?random=46'},
    {'name': '兔子专用粮 营养配方', 'price': 68.00, 'sales': 234, 'category': 3, 'image': 'https://picsum.photos/300/300?random=47'},
  ];

  @override
  void initState() {
    super.initState();
    // 根据传入的分类参数设置选中状态
    if (widget.category != null) {
      int index = _categories.indexOf(widget.category!);
      if (index != -1) {
        _selectedCategory = index;
      }
    }
  }
  
  List<Map<String, dynamic>> get _filteredGoods {
    if (_selectedCategory == 0) {
      return _allGoods; // 全部
    }
    return _allGoods.where((goods) => goods['category'] == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Column(
        children: [
          // 顶部标题栏
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(FontAwesomeIcons.arrowLeft.asIconData, size: 24, color: Color(0xFF666666)),
                ),
                Expanded(
                  child: Center(
                    child: Text('宠物用品', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  ),
                ),
                SizedBox(width: 48),
              ],
            ),
          ),
          // 分类筛选栏
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: List.generate(_categories.length, (index) {
                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategory = index;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: _selectedCategory == index ? Color(0xFFFF6B81) : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Text(
                        _categories[index],
                        style: TextStyle(
                          color: _selectedCategory == index ? Color(0xFFFF6B81) : Color(0xFF666666),
                          fontWeight: _selectedCategory == index ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          // 排序栏
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_sorts.length, (index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedSort = index;
                    });
                  },
                  child: Text(
                    _sorts[index],
                    style: TextStyle(
                      color: _selectedSort == index ? Color(0xFFFF6B81) : Color(0xFF666666),
                      fontWeight: _selectedSort == index ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                );
              }),
            ),
          ),
          // 商品列表
          Expanded(
            child: _filteredGoods.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(FontAwesomeIcons.boxOpen.asIconData, size: 64, color: Color(0xFFCCCCCC)),
                        SizedBox(height: 16),
                        Text('此类商品已售空', style: TextStyle(fontSize: 16, color: Color(0xFF999999))),
                        SizedBox(height: 8),
                        Text('敬请期待上新', style: TextStyle(fontSize: 14, color: Color(0xFFCCCCCC))),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: EdgeInsets.all(10),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 15,
                      childAspectRatio: 0.7,
                    ),
                    itemCount: _filteredGoods.length,
                    itemBuilder: (context, index) {
                      return _buildGoodsItem(context, _filteredGoods[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoodsItem(BuildContext context, Map<String, dynamic> goods) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/goods/detail');
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              spreadRadius: 1,
              blurRadius: 3,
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
                borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                image: DecorationImage(
                  image: NetworkImage(goods['image']),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(goods['name'], style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
                  SizedBox(height: 5),
                  Text('¥${goods['price'].toStringAsFixed(2)}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
                  SizedBox(height: 5),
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
