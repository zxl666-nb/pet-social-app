import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pet_social_app/widgets/error_handler.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool isEditMode = false;
  bool isAllSelected = true;
  int cartCount = 3;
  List<CartItem> cartItems = [];
  bool isLoading = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadCartItems();
  }

  Future<void> _loadCartItems() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> cartItemStrings = prefs.getStringList('cartItems') ?? [];
      if (cartItemStrings.isEmpty) {
        // 初始化默认数据
        cartItems = [
          CartItem(
            id: '1',
            name: '宠物专用狗粮 天然无添加',
            spec: '1.5kg装',
            price: 128.00,
            quantity: 1,
            image: 'https://picsum.photos/200/200?random=60',
            isSelected: true,
          ),
          CartItem(
            id: '2',
            name: '宠物猫砂 天然膨润土',
            spec: '10kg装',
            price: 89.00,
            quantity: 1,
            image: 'https://picsum.photos/200/200?random=61',
            isSelected: true,
          ),
          CartItem(
            id: '3',
            name: '宠物玩具 橡胶球',
            spec: '中号',
            price: 39.00,
            quantity: 1,
            image: 'https://picsum.photos/200/200?random=62',
            isSelected: true,
          ),
        ];
        await _saveCartItems();
      } else {
        // 从存储中加载数据
        cartItems = cartItemStrings.map((itemStr) {
          List<String> parts = itemStr.split('|');
          return CartItem(
            id: parts[0],
            name: parts[1],
            spec: parts[2],
            price: double.parse(parts[3]),
            quantity: int.parse(parts[4]),
            image: parts[5],
            isSelected: parts[6] == 'true',
          );
        }).toList();
      }
      isAllSelected = cartItems.isEmpty || cartItems.every((item) => item.isSelected);
      cartCount = cartItems.length;
      setState(() {
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = '加载购物车数据失败，请重试';
      });
    }
  }

  Future<void> _saveCartItems() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> cartItemStrings = cartItems.map((item) {
        return '${item.id}|${item.name}|${item.spec}|${item.price}|${item.quantity}|${item.image}|${item.isSelected}';
      }).toList();
      await prefs.setStringList('cartItems', cartItemStrings);
      cartCount = cartItems.length;
    } catch (e) {
      // 显示错误提示
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('保存购物车数据失败，请重试')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double totalPrice = cartItems
        .where((item) => item.isSelected)
        .fold(0.0, (sum, item) => sum + (item.price * item.quantity));
    int selectedCount = cartItems.where((item) => item.isSelected).length;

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
                    child: Text('我的购物车', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      isEditMode = !isEditMode;
                    });
                  },
                  child: Text(isEditMode ? '完成' : '编辑', style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
          // 购物车商品列表
          Expanded(
            child: isLoading
                ? ErrorHandler.buildLoadingWidget()
                : errorMessage != null
                    ? ErrorHandler.buildErrorWidget(errorMessage!, onRetry: () {
                        _loadCartItems();
                      })
                    : cartItems.isEmpty
                        ? _buildEmptyCart()
                        : ListView.builder(
                            itemCount: cartItems.length,
                            itemBuilder: (context, index) {
                              return _buildCartItem(cartItems[index], index);
                            },
                          ),
          ),
          // 底部结算栏
          if (!isLoading && errorMessage == null && cartItems.isNotEmpty)
            Container(
              height: 60,
              padding: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.grey.shade200)),
              ),
              child: Row(
                children: [
                  // 全选按钮
                  Row(
                    children: [
                      Checkbox(
                        value: isAllSelected,
                        onChanged: (value) {
                              setState(() {
                                isAllSelected = value ?? false;
                                cartItems.forEach((item) => item.isSelected = isAllSelected);
                                _saveCartItems();
                              });
                            },
                      ),
                      Text('全选', style: TextStyle(fontSize: 14)),
                    ],
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (!isEditMode)
                          Row(
                            children: [
                              Text('合计：', style: TextStyle(fontSize: 14)),
                              Text('¥${totalPrice.toStringAsFixed(2)}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red)),
                              SizedBox(width: 16),
                              TextButton(
                                onPressed: () {
                                  // 跳转优惠券列表页
                                },
                                child: Text('优惠券', style: TextStyle(fontSize: 14, color: Colors.grey)),
                              ),
                            ],
                          ),
                        SizedBox(width: 16),
                        ElevatedButton(
                          onPressed: selectedCount > 0
                              ? () {
                                  if (isEditMode) {
                                    // 删除选中商品
                                    setState(() {
                                      cartItems.removeWhere((item) => item.isSelected);
                                      isAllSelected = cartItems.isEmpty || cartItems.every((item) => item.isSelected);
                                      _saveCartItems();
                                    });
                                  } else {
                                    // 跳转支付页，携带勾选商品信息
                                    List<CartItem> selectedItems = cartItems.where((item) => item.isSelected).toList();
                                    Navigator.pushNamed(context, '/pay', arguments: {
                                      'items': selectedItems,
                                      'totalPrice': totalPrice,
                                    });
                                  }
                                }
                              : null,
                          child: Text(isEditMode ? '删除' : '结算($selectedCount)', style: TextStyle(fontSize: 16)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: selectedCount > 0 ? Colors.red : Colors.grey.shade300,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey.shade300),
          SizedBox(height: 16),
          Text('购物车为空', style: TextStyle(fontSize: 16, color: Colors.grey)),
          SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/mall');
            },
            child: Text('去购物', style: TextStyle(fontSize: 16, color: Colors.blue)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              side: BorderSide(color: Colors.blue),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(CartItem item, int index) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Checkbox(
            value: item.isSelected,
            onChanged: (value) {
              setState(() {
                item.isSelected = value ?? false;
                isAllSelected = cartItems.every((item) => item.isSelected);
                _saveCartItems();
              });
            },
          ),
          SizedBox(width: 10),
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage(item.image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: TextStyle(fontSize: 14)),
                SizedBox(height: 5),
                Text(item.spec, style: TextStyle(fontSize: 12, color: Colors.grey)),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('¥${item.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.remove_circle_outline),
                          onPressed: () {
                            if (item.quantity > 1) {
                              setState(() {
                                item.quantity--;
                                _saveCartItems();
                              });
                            }
                          },
                        ),
                        Text(item.quantity.toString(), style: TextStyle(fontSize: 14)),
                        IconButton(
                          icon: Icon(Icons.add_circle_outline),
                          onPressed: () {
                            setState(() {
                              item.quantity++;
                              _saveCartItems();
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (isEditMode)
            IconButton(
              icon: Icon(Icons.delete, color: Colors.grey),
              onPressed: () {
                // 弹出确认弹窗
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text('确认删除'),
                      content: Text('确定要删除该商品吗？'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text('取消'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            setState(() {
                              cartItems.removeAt(index);
                              isAllSelected = cartItems.isEmpty || cartItems.every((item) => item.isSelected);
                              _saveCartItems();
                            });
                          },
                          child: Text('确定', style: TextStyle(color: Colors.red)),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
        ],
      ),
    );
  }
}

class CartItem {
  String id;
  String name;
  String spec;
  double price;
  int quantity;
  String image;
  bool isSelected;

  CartItem({
    required this.id,
    required this.name,
    required this.spec,
    required this.price,
    required this.quantity,
    required this.image,
    required this.isSelected,
  });
}