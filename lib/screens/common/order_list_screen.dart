import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pet_social_app/widgets/error_handler.dart';

class OrderListScreen extends StatefulWidget {
  final String? status;

  const OrderListScreen({super.key, this.status});

  @override
  _OrderListScreenState createState() => _OrderListScreenState();
}

class _OrderListScreenState extends State<OrderListScreen> {
  String _currentStatus = '全部';
  List<OrderItem> orders = [];

  @override
  void initState() {
    super.initState();
    _currentStatus = widget.status ?? '全部';
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> orderStrings = prefs.getStringList('orders') ?? [];
    if (orderStrings.isEmpty) {
      // 初始化默认数据
      orders = [
        OrderItem(
          id: '1',
          shopName: '宠物乐园',
          status: '待付款',
          products: [
            Product(name: '宠物专用狗粮 天然无添加', spec: '1.5kg装', price: 128.00, quantity: 1, image: 'https://picsum.photos/200/200?random=80'),
          ],
          totalPrice: 128.00,
        ),
        OrderItem(
          id: '2',
          shopName: '宠物用品店',
          status: '待发货',
          products: [
            Product(name: '宠物猫砂 天然膨润土', spec: '10kg装', price: 89.00, quantity: 1, image: 'https://picsum.photos/200/200?random=81'),
          ],
          totalPrice: 89.00,
        ),
        OrderItem(
          id: '3',
          shopName: '宠物玩具店',
          status: '待收货',
          products: [
            Product(name: '宠物玩具 橡胶球', spec: '中号', price: 39.00, quantity: 2, image: 'https://picsum.photos/200/200?random=82'),
          ],
          totalPrice: 78.00,
        ),
        OrderItem(
          id: '4',
          shopName: '宠物食品店',
          status: '售后',
          products: [
            Product(name: '宠物零食 鸡肉条', spec: '200g', price: 25.00, quantity: 3, image: 'https://picsum.photos/200/200?random=83'),
          ],
          totalPrice: 75.00,
        ),
      ];
      _saveOrders();
    } else {
      // 从存储中加载数据
      orders = orderStrings.map((orderStr) {
        List<String> parts = orderStr.split('|');
        String id = parts[0];
        String shopName = parts[1];
        String status = parts[2];
        double totalPrice = double.parse(parts[3]);
        // 解析产品数据
        List<Product> products = [];
        String productsStr = parts[4];
        List<String> productParts = productsStr.split(';');
        for (String productPart in productParts) {
          if (productPart.isNotEmpty) {
            List<String> productDetails = productPart.split(',');
            products.add(Product(
              name: productDetails[0],
              spec: productDetails[1],
              price: double.parse(productDetails[2]),
              quantity: int.parse(productDetails[3]),
              image: productDetails[4],
            ));
          }
        }
        return OrderItem(
          id: id,
          shopName: shopName,
          status: status,
          products: products,
          totalPrice: totalPrice,
        );
      }).toList();
    }
    setState(() {});
  }

  Future<void> _saveOrders() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> orderStrings = orders.map((order) {
      // 序列化产品数据
      String productsStr = order.products.map((product) {
        return '${product.name},${product.spec},${product.price},${product.quantity},${product.image}';
      }).join(';');
      return '${order.id}|${order.shopName}|${order.status}|${order.totalPrice}|$productsStr';
    }).toList();
    await prefs.setStringList('orders', orderStrings);
  }

  void _changeStatus(String status) {
    setState(() {
      _currentStatus = status;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<OrderItem> filteredOrders = _currentStatus == '全部'
        ? orders
        : orders.where((order) => order.status == _currentStatus).toList();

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
                    child: Text('我的订单', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                SizedBox(width: 48), // 为了让标题居中
              ],
            ),
          ),
          // 订单状态筛选
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => _changeStatus('全部'),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: _currentStatus == '全部' ? Border(bottom: BorderSide(color: Colors.blue, width: 2)) : null,
                      ),
                      child: Text('全部', style: TextStyle(
                        color: _currentStatus == '全部' ? Colors.blue : Colors.grey,
                        fontWeight: _currentStatus == '全部' ? FontWeight.bold : FontWeight.normal,
                      )),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _changeStatus('待付款'),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: _currentStatus == '待付款' ? Border(bottom: BorderSide(color: Colors.blue, width: 2)) : null,
                      ),
                      child: Text('待付款', style: TextStyle(
                        color: _currentStatus == '待付款' ? Colors.blue : Colors.grey,
                        fontWeight: _currentStatus == '待付款' ? FontWeight.bold : FontWeight.normal,
                      )),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _changeStatus('待发货'),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: _currentStatus == '待发货' ? Border(bottom: BorderSide(color: Colors.blue, width: 2)) : null,
                      ),
                      child: Text('待发货', style: TextStyle(
                        color: _currentStatus == '待发货' ? Colors.blue : Colors.grey,
                        fontWeight: _currentStatus == '待发货' ? FontWeight.bold : FontWeight.normal,
                      )),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _changeStatus('待收货'),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: _currentStatus == '待收货' ? Border(bottom: BorderSide(color: Colors.blue, width: 2)) : null,
                      ),
                      child: Text('待收货', style: TextStyle(
                        color: _currentStatus == '待收货' ? Colors.blue : Colors.grey,
                        fontWeight: _currentStatus == '待收货' ? FontWeight.bold : FontWeight.normal,
                      )),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _changeStatus('售后'),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: _currentStatus == '售后' ? Border(bottom: BorderSide(color: Colors.blue, width: 2)) : null,
                      ),
                      child: Text('售后', style: TextStyle(
                        color: _currentStatus == '售后' ? Colors.blue : Colors.grey,
                        fontWeight: _currentStatus == '售后' ? FontWeight.bold : FontWeight.normal,
                      )),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // 订单列表
          Expanded(
            child: filteredOrders.isEmpty
                ? _buildEmptyOrder()
                : ListView.builder(
                    itemCount: filteredOrders.length,
                    itemBuilder: (context, index) {
                      return _buildOrderItem(context, filteredOrders[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyOrder() {
    String emptyText = '暂无订单';
    if (_currentStatus == '待付款') {
      emptyText = '暂无待付款订单';
    } else if (_currentStatus == '待发货') {
      emptyText = '暂无待发货订单';
    } else if (_currentStatus == '待收货') {
      emptyText = '暂无待收货订单';
    } else if (_currentStatus == '售后') {
      emptyText = '暂无售后订单';
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.receipt_long_outlined, size: 80, color: Colors.grey.shade300),
          SizedBox(height: 16),
          Text(emptyText, style: TextStyle(fontSize: 16, color: Colors.grey)),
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

  Widget _buildOrderItem(BuildContext context, OrderItem order) {
    return GestureDetector(
      onTap: () {
          // 跳转到订单详情页面
          Navigator.pushNamed(context, '/order/detail', arguments: {'orderId': order.id});
        },
      child: Container(
        margin: EdgeInsets.only(top: 10),
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(order.shopName, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text(order.status, style: TextStyle(
                  fontSize: 12, 
                  color: order.status == '待付款' ? Colors.red : Colors.grey,
                )),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: NetworkImage(order.products[0].image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(order.products[0].name, style: TextStyle(fontSize: 14)),
                      SizedBox(height: 4),
                      Text(order.products[0].spec, style: TextStyle(fontSize: 12, color: Colors.grey)),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('¥${order.products[0].price.toStringAsFixed(2)}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
                          Text('x${order.products[0].quantity}', style: TextStyle(fontSize: 14, color: Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('合计：', style: TextStyle(fontSize: 14)),
                Text('¥${order.totalPrice.toStringAsFixed(2)}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
              ],
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (order.status == '待付款')
                  OutlinedButton(
                    onPressed: () {
                      // 弹出确认弹窗
                      _showCancelOrderDialog(order.id);
                    },
                    child: Text('取消订单', style: TextStyle(fontSize: 14, color: Colors.grey)),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                if (order.status == '待付款')
                  SizedBox(width: 10),
                if (order.status == '待付款')
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/pay');
                    },
                    child: Text('去支付', style: TextStyle(fontSize: 14)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                if (order.status == '待发货')
                  OutlinedButton(
                    onPressed: () {
                      // 弹出确认弹窗
                      _showCancelOrderDialog(order.id);
                    },
                    child: Text('取消订单', style: TextStyle(fontSize: 14, color: Colors.grey)),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                if (order.status == '待收货')
                  ElevatedButton(
                    onPressed: () {
                      // 弹出确认弹窗
                      _showConfirmReceiptDialog(order.id);
                    },
                    child: Text('确认收货', style: TextStyle(fontSize: 14)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                if (order.status == '售后')
                  ElevatedButton(
                    onPressed: () {
                      // 跳转售后详情页
                    },
                    child: Text('查看售后', style: TextStyle(fontSize: 14)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showCancelOrderDialog(String orderId) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('确认取消'),
          content: Text('确定要取消该订单吗？'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('取消'),
            ),
            TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    // 处理取消订单逻辑
                    setState(() {
                      orders.removeWhere((order) => order.id == orderId);
                      _saveOrders();
                    });
                  },
                  child: Text('确定', style: TextStyle(color: Colors.red)),
                ),
          ],
        );
      },
    );
  }

  void _showConfirmReceiptDialog(String orderId) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('确认收货'),
          content: Text('确定已收到商品吗？'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('取消'),
            ),
            TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    // 处理确认收货逻辑
                    setState(() {
                      OrderItem? order = orders.firstWhere((order) => order.id == orderId);
                      if (order != null) {
                        order.status = '已完成';
                      }
                      _saveOrders();
                    });
                  },
                  child: Text('确定', style: TextStyle(color: Colors.green)),
                ),
          ],
        );
      },
    );
  }
}

class OrderItem {
  String id;
  String shopName;
  String status;
  List<Product> products;
  double totalPrice;

  OrderItem({
    required this.id,
    required this.shopName,
    required this.status,
    required this.products,
    required this.totalPrice,
  });
}

class Product {
  String name;
  String spec;
  double price;
  int quantity;
  String image;

  Product({
    required this.name,
    required this.spec,
    required this.price,
    required this.quantity,
    required this.image,
  });
}