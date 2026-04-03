import 'dart:async';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pet_social_app/utils/extensions.dart';
import 'package:pet_social_app/widgets/error_handler.dart';

class MallScreen extends StatefulWidget {
  const MallScreen({super.key});

  @override
  _MallScreenState createState() => _MallScreenState();
}

class _MallScreenState extends State<MallScreen> {
  int cartCount = 0;
  String selectedCategory = '';
  bool isLoading = false;
  String? errorMessage;
  
  // 轮播图相关
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;
  bool _showLeftButton = false;
  bool _showRightButton = false;
  
  // 轮播图数据
  final List<Map<String, dynamic>> _banners = [
    {
      'image': 'https://picsum.photos/800/400?random=1',
      'title': '宠物食品大促销',
      'description': '全场食品5折起',
      'link': '/category/goods',
      'arguments': {'category': '食品'},
    },
    {
      'image': 'https://picsum.photos/800/400?random=2',
      'title': '新用户专享',
      'description': '首单立减50元',
      'link': '/category/goods',
      'arguments': {'category': '用品'},
    },
    {
      'image': 'https://picsum.photos/800/400?random=3',
      'title': '宠物美容服务',
      'description': '专业美容师上门服务',
      'link': '/local/service',
      'arguments': {},
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadCartCount();
    _startAutoPlay();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadCartCount() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> cartItemStrings = prefs.getStringList('cartItems') ?? [];
      setState(() {
        cartCount = cartItemStrings.length;
        isLoading = false;
        errorMessage = null;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = '加载购物车数据失败，请重试';
      });
    }
  }

  // 开始自动轮播
  void _startAutoPlay() {
    _timer = Timer.periodic(Duration(seconds: 3), (timer) {
      if (_pageController.hasClients) {
        int nextPage = (_currentPage + 1) % _banners.length;
        _pageController.animateToPage(
          nextPage,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  // 停止自动轮播
  void _stopAutoPlay() {
    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: isLoading
            ? ErrorHandler.buildLoadingWidget()
            : errorMessage != null
                ? ErrorHandler.buildErrorWidget(errorMessage!, onRetry: () {
                    setState(() {
                      errorMessage = null;
                      isLoading = true;
                      _loadCartCount();
                    });
                  })
                : SingleChildScrollView(
                    child: Column(
                      children: [
                        // 顶部搜索栏
                        Container(
                          padding: const EdgeInsets.all(16),
                          color: Colors.white,
                          child: Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pushNamed(context, '/search');
                                  },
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
                                        Text('搜索宠物用品 / 服务', style: TextStyle(color: const Color(0xFF999999), fontSize: 14)),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(context, '/cart').then((value) {
                                    _loadCartCount();
                                  });
                                },
                                child: Stack(
                                  children: [
                                    Icon(FontAwesomeIcons.cartShopping.asIconData, color: const Color(0xFF666666), size: 24),
                                    if (cartCount > 0)
                                      Positioned(
                                        top: -2,
                                        right: -2,
                                        child: Container(
                                          width: 16,
                                          height: 16,
                                          decoration: BoxDecoration(
                                            color: Colors.red,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Center(
                                            child: Text(cartCount.toString(), style: TextStyle(color: Colors.white, fontSize: 10)),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        // Banner轮播区
                        Container(
                          height: 160,
                          child: Stack(
                            children: [
                              GestureDetector(
                                onTapDown: (_) => _stopAutoPlay(),
                                onTapUp: (_) => _startAutoPlay(),
                                onTapCancel: () => _startAutoPlay(),
                                child: PageView.builder(
                                  controller: _pageController,
                                  itemCount: _banners.length,
                                  onPageChanged: (index) {
                                    setState(() {
                                      _currentPage = index;
                                    });
                                  },
                                  itemBuilder: (context, index) {
                                    final banner = _banners[index];
                                    return GestureDetector(
                                      onTap: () {
                                        Navigator.pushNamed(context, banner['link'], arguments: banner['arguments']);
                                      },
                                      child: Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          Image.network(
                                            banner['image'],
                                            width: double.infinity,
                                            height: 160,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Container(
                                                color: Colors.grey.shade200,
                                                child: Center(child: Icon(Icons.image_not_supported)),
                                              );
                                            },
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                                colors: [
                                                  Colors.transparent,
                                                  Colors.black.withOpacity(0.3),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            bottom: 30,
                                            left: 16,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  banner['title'],
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  banner['description'],
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                              // 左切换按钮
                              Positioned(
                                left: 16,
                                top: 0,
                                bottom: 0,
                                child: MouseRegion(
                                  onHover: (_) {
                                    setState(() {
                                      _showLeftButton = true;
                                    });
                                  },
                                  onExit: (_) {
                                    setState(() {
                                      _showLeftButton = false;
                                    });
                                  },
                                  child: GestureDetector(
                                    onTap: () {
                                      _stopAutoPlay();
                                      int prevPage = (_currentPage - 1 + _banners.length) % _banners.length;
                                      _pageController.animateToPage(
                                        prevPage,
                                        duration: Duration(milliseconds: 300),
                                        curve: Curves.easeInOut,
                                      );
                                      _startAutoPlay();
                                    },
                                    child: AnimatedOpacity(
                                      opacity: _showLeftButton ? 0.6 : 0.0,
                                      duration: Duration(milliseconds: 200),
                                      child: Container(
                                        width: 40,
                                        height: 40,
                                        decoration: BoxDecoration(
                                          color: Colors.black,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Icon(Icons.chevron_left, color: Colors.white, size: 24),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              // 右切换按钮
                              Positioned(
                                right: 16,
                                top: 0,
                                bottom: 0,
                                child: MouseRegion(
                                  onHover: (_) {
                                    setState(() {
                                      _showRightButton = true;
                                    });
                                  },
                                  onExit: (_) {
                                    setState(() {
                                      _showRightButton = false;
                                    });
                                  },
                                  child: GestureDetector(
                                    onTap: () {
                                      _stopAutoPlay();
                                      int nextPage = (_currentPage + 1) % _banners.length;
                                      _pageController.animateToPage(
                                        nextPage,
                                        duration: Duration(milliseconds: 300),
                                        curve: Curves.easeInOut,
                                      );
                                      _startAutoPlay();
                                    },
                                    child: AnimatedOpacity(
                                      opacity: _showRightButton ? 0.6 : 0.0,
                                      duration: Duration(milliseconds: 200),
                                      child: Container(
                                        width: 40,
                                        height: 40,
                                        decoration: BoxDecoration(
                                          color: Colors.black,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Icon(Icons.chevron_right, color: Colors.white, size: 24),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 10,
                                left: 0,
                                right: 0,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: List.generate(_banners.length, (index) {
                                    return Container(
                                      width: _currentPage == index ? 16 : 8,
                                      height: 8,
                                      margin: const EdgeInsets.symmetric(horizontal: 4),
                                      decoration: BoxDecoration(
                                        color: _currentPage == index ? Colors.white : Colors.white.withOpacity(0.5),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    );
                                  }),
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        // 分类导航
                        Container(
                          padding: const EdgeInsets.all(16),
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          color: Colors.white,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                _buildCategoryItem(context, FontAwesomeIcons.utensils.asIconData, '食品', '食品'),
                                _buildCategoryItem(context, FontAwesomeIcons.bagShopping.asIconData, '用品', '用品'),
                                _buildCategoryItem(context, FontAwesomeIcons.gamepad.asIconData, '玩具', '玩具'),
                                _buildCategoryItem(context, FontAwesomeIcons.stethoscope.asIconData, '医疗', '医疗'),
                                _buildCategoryItem(context, FontAwesomeIcons.scissors.asIconData, '美容', '美容'),
                                _buildCategoryItem(context, FontAwesomeIcons.home.asIconData, '寄养', '寄养'),
                              ],
                            ),
                          ),
                        ),
                        
                        // 优惠活动区
                        Container(
                          padding: const EdgeInsets.all(16),
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          color: Colors.white,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('今日特惠', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF333333))),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildActivityCard(context, '秒杀', Colors.red, '限时5折'),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildActivityCard(context, '拼团', Colors.orange, '3人成团'),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildActivityCard(context, '满减', Colors.blue, '满200减50'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        
                        // 推荐商品区
                        Container(
                          padding: const EdgeInsets.all(16),
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          color: Colors.white,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('为你推荐', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF333333))),
                              const SizedBox(height: 12),
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 0.73,
                                ),
                                itemCount: 4,
                                itemBuilder: (context, index) {
                                  return _buildGoodsItem(context);
                                },
                              ),
                            ],
                          ),
                        ),
                        
                        // 本地服务入口
                        Container(
                          padding: const EdgeInsets.all(16),
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          color: Colors.white,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('本地宠物服务', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF333333))),
                              const SizedBox(height: 12),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    _buildLocalServiceCard(context, '医院', 'https://picsum.photos/300/300?random=10'),
                                    const SizedBox(width: 12),
                                    _buildLocalServiceCard(context, '美容', 'https://picsum.photos/300/300?random=11'),
                                    const SizedBox(width: 12),
                                    _buildLocalServiceCard(context, '寄养', 'https://picsum.photos/300/300?random=12'),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 100), // 为底部导航栏留出空间
                      ],
                    ),
                  ),
      ),
    );
  }

  Widget _buildCategoryItem(BuildContext context, IconData icon, String title, String category) {
    bool isSelected = selectedCategory == category;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      child: InkWell(
        onTap: () {
          setState(() {
            selectedCategory = category;
          });
          Navigator.pushNamed(context, '/category/goods', arguments: {'category': category});
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: 80,
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFFE6F7FF) : const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: isSelected ? const Color(0xFF1890FF) : const Color(0xFF666666), size: 24),
              ),
              const SizedBox(height: 8),
              Text(title, style: TextStyle(fontSize: 14, color: isSelected ? const Color(0xFF1890FF) : const Color(0xFF333333)), textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityCard(BuildContext context, String title, Color color, String content) {
    return InkWell(
      onTap: () {
        // 跳转到对应活动商品页
        if (title == '秒杀') {
          Navigator.pushNamed(context, '/category/goods', arguments: {'category': '食品', 'promotion': 'seckill'});
        } else if (title == '拼团') {
          Navigator.pushNamed(context, '/category/goods', arguments: {'category': '用品', 'promotion': 'group'});
        } else if (title == '满减') {
          Navigator.pushNamed(context, '/category/goods', arguments: {'category': '玩具', 'promotion': 'discount'});
        }
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
              Text(content, style: TextStyle(fontSize: 12, color: color)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGoodsItem(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, '/goods/detail');
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 160,
        height: 220,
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
                  image: NetworkImage('https://picsum.photos/300/300?random=40'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('宠物专用狗粮 天然无添加', style: TextStyle(fontSize: 14), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('¥128.00', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
                      const SizedBox(width: 8),
                      Text('¥198.00', style: TextStyle(fontSize: 12, color: Color(0xFF999999), decoration: TextDecoration.lineThrough)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('销量: 1256', style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
                      InkWell(
                        onTap: () async {
                          // 直接加入购物车（默认规格）
                          await _addToCart();
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: EdgeInsets.all(4),
                          child: Icon(FontAwesomeIcons.cartPlus.asIconData, size: 18, color: Color(0xFF666666)),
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

  Future<void> _addToCart() async {
    // 模拟加入购物车操作
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> cartItems = prefs.getStringList('cartItems') ?? [];
    cartItems.add('{"id": "1", "name": "宠物专用狗粮 天然无添加", "price": "128.00", "quantity": "1"}');
    await prefs.setStringList('cartItems', cartItems);
    
    // 更新购物车数量
    setState(() {
      cartCount = cartItems.length;
    });
    
    // 显示加入购物车成功提示
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('加入购物车成功')),
    );
  }

  Widget _buildLocalServiceCard(BuildContext context, String title, String imageUrl) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/local/service');
      },
      child: Container(
        width: 120,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
            ),
          ),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Text(title, style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ),
    );
  }
}
