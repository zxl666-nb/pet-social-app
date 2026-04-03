import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';
import 'package:pet_social_app/widgets/error_handler.dart';

class PayScreen extends StatefulWidget {
  const PayScreen({super.key});

  @override
  _PayScreenState createState() => _PayScreenState();
}

class _PayScreenState extends State<PayScreen> {
  String selectedPaymentMethod = '微信支付';
  bool isAgreed = true;
  double totalPrice = 0.00;
  double discount = 20.00;
  double actualPrice = 0.00;
  List<dynamic> orderItems = [];
  String orderId = '';

  @override
  void initState() {
    super.initState();
    // 生成订单号
    orderId = '2024${DateTime.now().month.toString().padLeft(2, '0')}${DateTime.now().day.toString().padLeft(2, '0')}${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 接收来自购物车或商品详情页的参数
    final arguments = ModalRoute.of(context)?.settings.arguments as Map?;
    if (arguments != null) {
      if (arguments.containsKey('totalPrice')) {
        totalPrice = arguments['totalPrice'] as double;
        actualPrice = totalPrice - discount;
      }
      if (arguments.containsKey('items')) {
        orderItems = arguments['items'] as List<dynamic>;
      }
      if (arguments.containsKey('goodsId')) {
        // 来自商品详情页的立即购买
        orderItems = [
          {
            'name': '宠物专用狗粮 天然无添加',
            'quantity': arguments['quantity'] ?? 1,
            'price': 128.00,
          }
        ];
        totalPrice = 128.00;
        actualPrice = totalPrice - discount;
      }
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
                  onPressed: () {
                    // 弹出取消支付弹窗
                    _showCancelPaymentDialog();
                  },
                ),
                Expanded(
                  child: Center(
                    child: Text('确认支付', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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
                  // 订单信息
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.all(16),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('订单信息', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('订单号', style: TextStyle(fontSize: 12, color: Colors.grey)),
                            Text(orderId, style: TextStyle(fontSize: 12)),
                          ],
                        ),
                        SizedBox(height: 12),
                        // 动态显示商品列表
                        if (orderItems.isNotEmpty)
                          Column(
                            children: orderItems.map((item) {
                              return Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(item['name'] ?? item.name, style: TextStyle(fontSize: 14)),
                                      Text('×${item['quantity'] ?? item.quantity}', style: TextStyle(fontSize: 14)),
                                    ],
                                  ),
                                  SizedBox(height: 8),
                                ],
                              );
                            }).toList(),
                          )
                        else
                          Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('宠物专用狗粮 天然无添加', style: TextStyle(fontSize: 14)),
                                  Text('×1', style: TextStyle(fontSize: 14)),
                                ],
                              ),
                              SizedBox(height: 8),
                            ],
                          ),
                        SizedBox(height: 16),
                        Divider(height: 1, color: Colors.grey.shade200),
                        SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('总价', style: TextStyle(fontSize: 14)),
                            Text('¥${totalPrice.toStringAsFixed(2)}', style: TextStyle(fontSize: 14)),
                          ],
                        ),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('抵扣', style: TextStyle(fontSize: 14)),
                            Text('-¥${discount.toStringAsFixed(2)}', style: TextStyle(fontSize: 14, color: Colors.green)),
                          ],
                        ),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('实付', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            Text('¥${actualPrice.toStringAsFixed(2)}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // 支付方式
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.all(16),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('支付方式', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 16),
                        _buildPaymentOption('微信支付', FontAwesomeIcons.weixin.asIconData),
                        _buildPaymentOption('支付宝', FontAwesomeIcons.alipay.asIconData),
                      ],
                    ),
                  ),
                  // 协议勾选
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.all(16),
                    color: Colors.white,
                    child: Row(
                      children: [
                        Checkbox(
                          value: isAgreed,
                          onChanged: (value) {
                            setState(() {
                              isAgreed = value ?? false;
                            });
                          },
                        ),
                        Text('已阅读并同意相关协议', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                  SizedBox(height: 80), // 为底部支付按钮留出空间
                ],
              ),
            ),
          ),
          // 底部支付按钮
          Container(
            height: 56,
            padding: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade200)),
            ),
            child: ElevatedButton(
              onPressed: isAgreed
                  ? () {
                      // 调用对应支付 SDK，跳转支付界面
                      // 模拟支付完成
                      Navigator.pushNamed(context, '/pay_result', arguments: {
                        'orderId': orderId,
                        'amount': actualPrice,
                      });
                    }
                  : null,
              child: Text('确认支付 ¥${actualPrice.toStringAsFixed(2)}', style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                backgroundColor: isAgreed ? Colors.red : Colors.grey.shade300,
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

  Widget _buildPaymentOption(String name, IconData icon) {
    bool isSelected = selectedPaymentMethod == name;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPaymentMethod = name;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 24, color: isSelected ? Colors.green : Colors.grey),
            SizedBox(width: 15),
            Text(name, style: TextStyle(fontSize: 16)),
            Spacer(),
            if (isSelected)
              Icon(Icons.radio_button_checked, color: Colors.green)
            else
              Icon(Icons.radio_button_unchecked, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  void _showCancelPaymentDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('取消支付'),
          content: Text('确定取消支付？'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('继续支付'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: Text('取消支付', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
