import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pet_social_app/utils/extensions.dart';
import 'package:pet_social_app/widgets/error_handler.dart';

class GoodsDetailScreen extends StatefulWidget {
  const GoodsDetailScreen({super.key});

  @override
  _GoodsDetailScreenState createState() => _GoodsDetailScreenState();
}

class _GoodsDetailScreenState extends State<GoodsDetailScreen> {
  int currentImageIndex = 0;
  bool isFavorite = false;
  int cartCount = 0;
  String selectedSpec = '';
  bool showSpecPopup = false;
  bool isLoading = false;
  bool hasStock = true;

  List<String> productImages = [
    'https://picsum.photos/600/600?random=50',
    'https://picsum.photos/600/600?random=51',
    'https://picsum.photos/600/600?random=52',
    'https://picsum.photos/600/600?random=53',
  ];

  @override
  void initState() {
    super.initState();
    _loadCartCount();
  }

  Future<void> _loadCartCount() async {
    try {
      setState(() {
        isLoading = true;
      });
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> cartItemStrings = prefs.getStringList('cartItems') ?? [];
      setState(() {
        cartCount = cartItemStrings.length;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        // 显示错误提示
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('加载购物车数据失败')),
        );
      });
    }
  }

  Future<void> _addToCart() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> cartItemStrings = prefs.getStringList('cartItems') ?? [];
      
      // 生成唯一ID
      String id = DateTime.now().millisecondsSinceEpoch.toString();
      
      // 创建新的购物车项
      String newItem = '$id|宠物专用狗粮 天然无添加|$selectedSpec|128.0|1|https://picsum.photos/200/200?random=60|true';
      cartItemStrings.add(newItem);
      
      // 保存到SharedPreferences
      await prefs.setStringList('cartItems', cartItemStrings);
      
      // 更新本地计数
      setState(() {
        cartCount = cartItemStrings.length;
      });
    } catch (e) {
      // 显示错误提示
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('添加购物车失败，请重试')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Column(
        children: [
          // 顶部标题栏
          Container(
            padding: EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Center(
                    child: Text('商品详情', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.share),
                  onPressed: () {},
                ),
                IconButton(
                  icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: isFavorite ? Colors.red : null),
                  onPressed: () {
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                ),
                Stack(
                  children: [
                    IconButton(
                      icon: Icon(FontAwesomeIcons.shoppingCart.asIconData),
                      onPressed: () {
                        Navigator.pushNamed(context, '/cart');
                      },
                    ),
                    if (cartCount > 0)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(cartCount.toString(), style: TextStyle(fontSize: 12, color: Colors.white)),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          // 内容
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // 商品图片轮播
                  Container(
                    width: double.infinity,
                    height: 250,
                    child: Stack(
                      children: [
                        PageView.builder(
                          itemCount: productImages.length,
                          onPageChanged: (index) {
                            setState(() {
                              currentImageIndex = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                // 弹出预览弹窗，支持双指放大
                                _showImagePreview(index);
                              },
                              child: Image.network(
                                productImages[index],
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: 250,
                              ),
                            );
                          },
                        ),
                        Positioned(
                          bottom: 10,
                          left: 0,
                          right: 0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: productImages.map((image) {
                              int index = productImages.indexOf(image);
                              return Container(
                                width: 8,
                                height: 8,
                                margin: EdgeInsets.symmetric(horizontal: 4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: currentImageIndex == index ? Colors.blue : Colors.white,
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 底部缩略图
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                    color: Colors.white,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: productImages.map((image) {
                          int index = productImages.indexOf(image);
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                currentImageIndex = index;
                              });
                            },
                            child: Container(
                              width: 40,
                              height: 40,
                              margin: EdgeInsets.only(right: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(
                                  color: currentImageIndex == index ? Colors.blue : Colors.grey.shade200,
                                  width: 2,
                                ),
                              ),
                              child: Image.network(
                                image,
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  // 商品信息
                  Container(
                    padding: EdgeInsets.all(20),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('宠物专用狗粮 天然无添加', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Text('¥128.00', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red)),
                            SizedBox(width: 10),
                            Text('¥198.00', style: TextStyle(fontSize: 14, color: Colors.grey, decoration: TextDecoration.lineThrough)),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          children: [
                            Text('销量: 1256', style: TextStyle(fontSize: 12, color: Colors.grey)),
                            SizedBox(width: 20),
                            Text('好评率: 98%', style: TextStyle(fontSize: 12, color: Colors.grey)),
                            SizedBox(width: 20),
                            if (!hasStock)
                              Text('暂无库存', style: TextStyle(fontSize: 12, color: Colors.red)),
                          ],
                        ),
                        SizedBox(height: 16),
                        // 规格选择按钮
                        GestureDetector(
                          onTap: hasStock ? () {
                            setState(() {
                              showSpecPopup = true;
                            });
                          } : null,
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade200),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('规格选择', style: TextStyle(fontSize: 16)),
                                Row(
                                  children: [
                                    Text(selectedSpec.isEmpty ? '请选择' : selectedSpec, style: TextStyle(fontSize: 14, color: selectedSpec.isEmpty ? Colors.grey : Colors.black)),
                                    Icon(Icons.chevron_right, color: Colors.grey),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 商品详情
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.all(20),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('商品详情', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 16),
                        // 图文区
                        Text('产品特点：', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        SizedBox(height: 10),
                        Text('1. 天然无添加，健康营养', style: TextStyle(fontSize: 14)),
                        SizedBox(height: 5),
                        Text('2. 富含蛋白质和维生素', style: TextStyle(fontSize: 14)),
                        SizedBox(height: 5),
                        Text('3. 适合各年龄段狗狗', style: TextStyle(fontSize: 14)),
                        SizedBox(height: 5),
                        Text('4. 促进消化吸收', style: TextStyle(fontSize: 14)),
                        SizedBox(height: 15),
                        Container(
                          width: double.infinity,
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: NetworkImage('https://picsum.photos/600/400?random=51'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        Container(
                          width: double.infinity,
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: NetworkImage('https://picsum.photos/600/400?random=52'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        // 参数表
                        Text('参数表', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 10),
                        Table(
                          border: TableBorder.all(color: Colors.grey.shade200),
                          children: [
                            TableRow(
                              children: [
                                Padding(padding: EdgeInsets.all(8), child: Text('品牌', style: TextStyle(fontSize: 14))),
                                Padding(padding: EdgeInsets.all(8), child: Text('宠物良品', style: TextStyle(fontSize: 14))),
                              ],
                            ),
                            TableRow(
                              children: [
                                Padding(padding: EdgeInsets.all(8), child: Text('规格', style: TextStyle(fontSize: 14))),
                                Padding(padding: EdgeInsets.all(8), child: Text('1.5kg/3kg/5kg', style: TextStyle(fontSize: 14))),
                              ],
                            ),
                            TableRow(
                              children: [
                                Padding(padding: EdgeInsets.all(8), child: Text('适用年龄', style: TextStyle(fontSize: 14))),
                                Padding(padding: EdgeInsets.all(8), child: Text('全年龄段', style: TextStyle(fontSize: 14))),
                              ],
                            ),
                            TableRow(
                              children: [
                                Padding(padding: EdgeInsets.all(8), child: Text('保质期', style: TextStyle(fontSize: 14))),
                                Padding(padding: EdgeInsets.all(8), child: Text('18个月', style: TextStyle(fontSize: 14))),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        // 售后说明
                        Text('售后说明', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 10),
                        Text('1. 7天无理由退换货', style: TextStyle(fontSize: 14)),
                        SizedBox(height: 5),
                        Text('2. 正品保障，假一赔十', style: TextStyle(fontSize: 14)),
                        SizedBox(height: 5),
                        Text('3. 满99元免运费', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ),
                  // 评价区
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.all(20),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('评价', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            TextButton(
                              onPressed: () {
                                // 跳转商品评价页
                              },
                              child: Text('更多', style: TextStyle(fontSize: 14, color: Colors.grey)),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        // 评价列表
                        Container(
                          height: 200,
                          child: ListView.builder(
                            itemCount: 3,
                            itemBuilder: (context, index) {
                              return Container(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('用户${index + 1}', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                                        Text('2024-03-${10 + index}', style: TextStyle(fontSize: 12, color: Colors.grey)),
                                      ],
                                    ),
                                    SizedBox(height: 8),
                                    Text('商品质量很好，狗狗很喜欢吃，物流也很快，非常满意！', style: TextStyle(fontSize: 14)),
                                    SizedBox(height: 8),
                                    if (index == 0)
                                      Row(
                                        children: [
                                          Container(
                                            width: 60,
                                            height: 60,
                                            margin: EdgeInsets.only(right: 8),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4),
                                              image: DecorationImage(
                                                image: NetworkImage('https://picsum.photos/100/100?random=60'),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          Container(
                                            width: 60,
                                            height: 60,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(4),
                                              image: DecorationImage(
                                                image: NetworkImage('https://picsum.photos/100/100?random=61'),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 80), // 为底部操作栏留出空间
                ],
              ),
            ),
          ),
          // 底部操作栏
          Container(
            height: 56,
            padding: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: (selectedSpec.isNotEmpty && hasStock) ? () async {
                      // 加入购物车
                      await _addToCart();
                      // 提示加入购物车成功
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('加入购物车成功')),
                        );
                      }
                    } : null,
                    child: Text('加入购物车', style: TextStyle(fontSize: 16, color: (selectedSpec.isNotEmpty && hasStock) ? null : Colors.grey)),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                      side: BorderSide(color: (selectedSpec.isNotEmpty && hasStock) ? Colors.blue : Colors.grey.shade300),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: (selectedSpec.isNotEmpty && hasStock) ? () {
                      // 跳转支付页
                      Navigator.pushNamed(context, '/pay', arguments: {
                        'goodsId': '123',
                        'spec': selectedSpec,
                        'quantity': 1,
                      });
                    } : null,
                    child: Text('立即购买', style: TextStyle(fontSize: 16)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: (selectedSpec.isNotEmpty && hasStock) ? Colors.red : Colors.grey.shade300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      // 规格选择弹窗
      floatingActionButton: showSpecPopup ? _buildSpecPopup() : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildSpecPopup() {
    return Container(
      width: double.infinity,
      height: 300,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('选择规格', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                IconButton(
                  icon: Icon(Icons.close),
                  onPressed: () {
                    setState(() {
                      showSpecPopup = false;
                    });
                  },
                ),
              ],
            ),
          ),
          Divider(height: 1, color: Colors.grey.shade200),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('尺寸', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      _buildSpecOption('1.5kg装'),
                      SizedBox(width: 16),
                      _buildSpecOption('3kg装'),
                      SizedBox(width: 16),
                      _buildSpecOption('5kg装'),
                    ],
                  ),
                  SizedBox(height: 24),
                  Text('口味', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      _buildSpecOption('鸡肉味'),
                      SizedBox(width: 16),
                      _buildSpecOption('牛肉味'),
                      SizedBox(width: 16),
                      _buildSpecOption('鱼肉味'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Divider(height: 1, color: Colors.grey.shade200),
          Container(
            padding: EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: selectedSpec.isNotEmpty
                  ? () {
                      setState(() {
                        showSpecPopup = false;
                      });
                    }
                  : null,
              child: Text('确定', style: TextStyle(fontSize: 16)),
              style: ElevatedButton.styleFrom(
                backgroundColor: selectedSpec.isNotEmpty ? Colors.blue : Colors.grey.shade300,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecOption(String option) {
    bool isSelected = selectedSpec == option;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedSpec = option;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey.shade200,
          ),
          borderRadius: BorderRadius.circular(8),
          color: isSelected ? Colors.blue.shade50 : Colors.white,
        ),
        child: Text(option, style: TextStyle(
          color: isSelected ? Colors.blue : Colors.black,
        )),
      ),
    );
  }

  void _showImagePreview(int index) {
    // 实现图片预览弹窗，支持双指放大
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          child: Container(
            width: double.infinity,
            height: 500,
            child: InteractiveViewer(
              panEnabled: true,
              boundaryMargin: const EdgeInsets.all(20.0),
              minScale: 0.5,
              maxScale: 3.0,
              child: Image.network(
                productImages[index],
                fit: BoxFit.contain,
              ),
            ),
          ),
        );
      },
    );
  }
}