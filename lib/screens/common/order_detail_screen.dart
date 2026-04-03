import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pet_social_app/widgets/error_handler.dart';

class OrderDetailScreen extends StatefulWidget {
  const OrderDetailScreen({super.key});

  @override
  _OrderDetailScreenState createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  OrderItem? order;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadOrder();
  }

  Future<void> _loadOrder() async {
    setState(() {
      isLoading = true;
    });

    // 接收订单ID
    final arguments = ModalRoute.of(context)?.settings.arguments as Map?;
    String orderId = arguments?['orderId'] ?? '';

    if (orderId.isNotEmpty) {
      // 从存储中加载订单数据
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> orderStrings = prefs.getStringList('orders') ?? [];

      for (String orderStr in orderStrings) {
        List<String> parts = orderStr.split('|');
        if (parts[0] == orderId) {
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
          setState(() {
            order = OrderItem(
              id: id,
              shopName: shopName,
              status: status,
              products: products,
              totalPrice: totalPrice,
            );
          });
          break;
        }
      }
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (order == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('订单不存在'),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text('返回'),
              ),
            ],
          ),
        ),
      );
    }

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
                    child: Text('订单详情', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                SizedBox(width: 48), // 为了让标题居中
              ],
            ),
          ),
          // 内容
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // 订单状态
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                    ),
                    child: Column(
                      children: [
                        Text(order!.status, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
                        SizedBox(height: 10),
                        if (order!.status == '待付款')
                          Text('请在24小时内完成支付', style: TextStyle(fontSize: 14, color: Colors.grey)),
                      ],
                    ),
                  ),
                  // 商品信息
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(order!.shopName, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 15),
                        ...order!.products.map((product) => Row(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(
                                  image: NetworkImage(product.image),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(product.name, style: TextStyle(fontSize: 14)),
                                  SizedBox(height: 5),
                                  Text(product.spec, style: TextStyle(fontSize: 12, color: Colors.grey)),
                                  SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('¥${product.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
                                      Text('x${product.quantity}', style: TextStyle(fontSize: 14, color: Colors.grey)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )),
                      ],
                    ),
                  ),
                  // 收货信息
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('收货信息', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 10),
                        Text('张三 13800138000', style: TextStyle(fontSize: 14)),
                        SizedBox(height: 5),
                        Text('北京市朝阳区建国路88号', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ),
                  // 订单信息
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('订单信息', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('订单编号', style: TextStyle(fontSize: 14, color: Colors.grey)),
                            Text(order!.id, style: TextStyle(fontSize: 14)),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('创建时间', style: TextStyle(fontSize: 14, color: Colors.grey)),
                            Text('2024-07-20 10:30:00', style: TextStyle(fontSize: 14)),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('支付方式', style: TextStyle(fontSize: 14, color: Colors.grey)),
                            Text('微信支付', style: TextStyle(fontSize: 14)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // 价格信息
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('价格信息', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('商品金额', style: TextStyle(fontSize: 14, color: Colors.grey)),
                            Text('¥${order!.totalPrice.toStringAsFixed(2)}', style: TextStyle(fontSize: 14)),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('运费', style: TextStyle(fontSize: 14, color: Colors.grey)),
                            Text('¥0.00', style: TextStyle(fontSize: 14)),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('优惠', style: TextStyle(fontSize: 14, color: Colors.grey)),
                            Text('¥0.00', style: TextStyle(fontSize: 14)),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('合计', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            Text('¥${order!.totalPrice.toStringAsFixed(2)}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                  // 底部操作按钮
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      children: [
                        if (order!.status == '待付款' || order!.status == '待发货')
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                // 弹出确认弹窗
                                _showCancelOrderDialog(order!.id);
                              },
                              child: Text('取消订单', style: TextStyle(fontSize: 14, color: Colors.grey)),
                              style: OutlinedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),
                          ),
                        if (order!.status == '待付款' || order!.status == '待发货')
                          SizedBox(width: 10),
                        if (order!.status == '待付款')
                          Expanded(
                            child: ElevatedButton(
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
                          ),
                        if (order!.status == '待收货')
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                // 弹出确认弹窗
                                _showConfirmReceiptDialog(order!.id);
                              },
                              child: Text('确认收货', style: TextStyle(fontSize: 14)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),
                          ),
                        if (order!.status == '售后')
                          Expanded(
                            child: ElevatedButton(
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
                          ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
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
              onPressed: () async {
                Navigator.pop(context);
                // 处理取消订单逻辑
                SharedPreferences prefs = await SharedPreferences.getInstance();
                List<String> orderStrings = prefs.getStringList('orders') ?? [];
                orderStrings.removeWhere((orderStr) => orderStr.startsWith('$orderId|'));
                await prefs.setStringList('orders', orderStrings);
                // 返回订单列表页面
                Navigator.pop(context);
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
              onPressed: () async {
                Navigator.pop(context);
                // 处理确认收货逻辑
                SharedPreferences prefs = await SharedPreferences.getInstance();
                List<String> orderStrings = prefs.getStringList('orders') ?? [];
                for (int i = 0; i < orderStrings.length; i++) {
                  if (orderStrings[i].startsWith('$orderId|')) {
                    List<String> parts = orderStrings[i].split('|');
                    parts[2] = '已完成';
                    orderStrings[i] = parts.join('|');
                    break;
                  }
                }
                await prefs.setStringList('orders', orderStrings);
                // 刷新当前页面
                _loadOrder();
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
