import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:pet_social_app/utils/extensions.dart';
import 'package:pet_social_app/providers/user_provider.dart';
import 'package:pet_social_app/providers/address_provider.dart';

class AddressManagementScreen extends StatefulWidget {
  const AddressManagementScreen({super.key});

  @override
  _AddressManagementScreenState createState() => _AddressManagementScreenState();
}

class _AddressManagementScreenState extends State<AddressManagementScreen> {
  @override
  void initState() {
    super.initState();
    // 加载地址数据
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      final addressProvider = Provider.of<AddressProvider>(context, listen: false);
      String userId = userProvider.userInfo['id'] ?? 'default_user';
      addressProvider.loadAddresses(userId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('我的地址'),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Icon(FontAwesomeIcons.arrowLeft.asIconData),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(FontAwesomeIcons.plus.asIconData),
            onPressed: () async {
              // 跳转到添加地址页面并等待返回结果
              final newAddress = await Navigator.pushNamed(context, '/settings/address/add');
              if (newAddress != null) {
                // 地址已经通过AddressProvider保存，这里不需要额外处理
              }
            },
          ),
        ],
      ),
      body: Consumer<AddressProvider>(
        builder: (context, addressProvider, child) {
          if (addressProvider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }
          
          final addresses = addressProvider.addresses;
          
          if (addresses.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(FontAwesomeIcons.mapMarkedAlt.asIconData, size: 48, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('暂无地址，请添加新地址', style: TextStyle(color: Colors.grey)),
                ],
              ),
            );
          }
          
          return ListView.builder(
            itemCount: addresses.length,
            itemBuilder: (context, index) {
              var address = addresses[index];
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(address['name'], style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            const SizedBox(width: 12),
                            Text(address['phone'], style: TextStyle(fontSize: 14, color: Theme.of(context).textTheme.bodySmall?.color)),
                          ],
                        ),
                        if (address['isDefault'])
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Theme.of(context).primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text('默认', style: TextStyle(fontSize: 12, color: Theme.of(context).primaryColor)),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(address['address'], style: TextStyle(fontSize: 14)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {
                            // 编辑地址
                            Navigator.pushNamed(context, '/settings/address/edit', arguments: address);
                          },
                          child: Text('编辑', style: TextStyle(fontSize: 14, color: Theme.of(context).textTheme.bodyMedium?.color)),
                        ),
                        const SizedBox(width: 24),
                        TextButton(
                          onPressed: () {
                            // 删除地址
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text('删除地址'),
                                content: Text('确定要删除这个地址吗？'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text('取消'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      final userProvider = Provider.of<UserProvider>(context, listen: false);
                                      String userId = userProvider.userInfo['id'] ?? 'default_user';
                                      addressProvider.deleteAddress(userId, address['id']);
                                      Navigator.pop(context);
                                    },
                                    child: Text('确定', style: TextStyle(color: Colors.red)),
                                  ),
                                ],
                              ),
                            );
                          },
                          child: Text('删除', style: TextStyle(fontSize: 14, color: Colors.red)),
                        ),
                        if (!address['isDefault'])
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {
                                  // 设置为默认地址
                                  final userProvider = Provider.of<UserProvider>(context, listen: false);
                                  String userId = userProvider.userInfo['id'] ?? 'default_user';
                                  
                                  // 先将所有地址设置为非默认
                                  for (var addr in addresses) {
                                    if (addr['isDefault']) {
                                      addressProvider.updateAddress(userId, addr['id'], {'isDefault': false});
                                    }
                                  }
                                  // 再将当前地址设置为默认
                                  addressProvider.updateAddress(userId, address['id'], {'isDefault': true});
                                },
                                child: Text('设为默认', style: TextStyle(fontSize: 14, color: Theme.of(context).primaryColor)),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}