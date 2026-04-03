import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class PayResultScreen extends StatelessWidget {
  const PayResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 接收来自支付页面的参数
    final arguments = ModalRoute.of(context)?.settings.arguments as Map?;
    String orderId = arguments?['orderId'] ?? '20240720123456';
    double amount = arguments?['amount'] ?? 384.00;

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
                    child: Text('支付结果', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                SizedBox(width: 48), // 为了让标题居中
              ],
            ),
          ),
          // 内容
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Icon(FontAwesomeIcons.check.asIconData, size: 60, color: Colors.green),
                  ),
                  SizedBox(height: 30),
                  Text('支付成功', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 15),
                  Text('订单号：$orderId', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  SizedBox(height: 10),
                  Text('支付金额：¥${amount.toStringAsFixed(2)}', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  SizedBox(height: 50),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 30),
                    child: Column(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/order/detail', arguments: {'orderId': orderId});
                          },
                          child: Text('查看订单', style: TextStyle(fontSize: 16)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            minimumSize: Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        OutlinedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/');
                          },
                          child: Text('返回首页', style: TextStyle(fontSize: 16, color: Colors.blue)),
                          style: OutlinedButton.styleFrom(
                            minimumSize: Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
