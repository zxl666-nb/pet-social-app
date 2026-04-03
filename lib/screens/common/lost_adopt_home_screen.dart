import 'package:flutter/material.dart';

class LostAdoptHomeScreen extends StatefulWidget {
  const LostAdoptHomeScreen({super.key});

  @override
  _LostAdoptHomeScreenState createState() => _LostAdoptHomeScreenState();
}

class _LostAdoptHomeScreenState extends State<LostAdoptHomeScreen> {
  bool isLostPet = true; // true: 寻宠, false: 领养
  String selectedCategory = '全部';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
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
                  IconButton(
                    icon: Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: Center(
                      child: Text('寻宠领养', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  SizedBox(width: 48), // 为了让标题居中
                ],
              ),
            ),
            // 搜索栏
            Container(
              padding: EdgeInsets.all(15),
              child: TextField(
                decoration: InputDecoration(
                  hintText: '搜索宠物名称或特征',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
            ),
            // 标签栏
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isLostPet = true;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border(bottom: BorderSide(color: isLostPet ? Colors.blue : Colors.transparent, width: 2)),
                        ),
                        child: Text('寻宠', style: TextStyle(
                          color: isLostPet ? Colors.blue : Colors.grey,
                          fontWeight: isLostPet ? FontWeight.bold : FontWeight.normal,
                        )),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isLostPet = false;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border(bottom: BorderSide(color: !isLostPet ? Colors.blue : Colors.transparent, width: 2)),
                        ),
                        child: Text('领养', style: TextStyle(
                          color: !isLostPet ? Colors.blue : Colors.grey,
                          fontWeight: !isLostPet ? FontWeight.bold : FontWeight.normal,
                        )),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // 筛选栏
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = '全部';
                      });
                    },
                    child: Text('全部', style: TextStyle(color: selectedCategory == '全部' ? Colors.blue : Colors.grey)),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = '狗狗';
                      });
                    },
                    child: Text('狗狗', style: TextStyle(color: selectedCategory == '狗狗' ? Colors.blue : Colors.grey)),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = '猫咪';
                      });
                    },
                    child: Text('猫咪', style: TextStyle(color: selectedCategory == '猫咪' ? Colors.blue : Colors.grey)),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = '其他';
                      });
                    },
                    child: Text('其他', style: TextStyle(color: selectedCategory == '其他' ? Colors.blue : Colors.grey)),
                  ),
                ],
              ),
            ),
            // 列表
            Expanded(
              child: ListView.builder(
                itemCount: 5,
                itemBuilder: (context, index) {
                  return isLostPet ? _buildLostPetItem(context) : _buildAdoptPetItem(context);
                },
              ),
            ),
            SizedBox(height: 100), // 为底部导航栏留出空间
          ],
        ),
      ),
    );
  }

  Widget _buildLostPetItem(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(15),
      padding: EdgeInsets.all(15),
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
          Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: NetworkImage('https://picsum.photos/200/200?random=100'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('寻找走失的金毛犬', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text('丢失时间：2024-07-19', style: TextStyle(fontSize: 14, color: Colors.grey)),
                    SizedBox(height: 5),
                    Text('丢失地点：北京市朝阳区', style: TextStyle(fontSize: 14, color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          Text('特征：金色毛发，脖子上有蓝色项圈，性格温顺，回应名字"小金"', style: TextStyle(fontSize: 14)),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/lost/pet');
                },
                child: Text('查看详情', style: TextStyle(fontSize: 14)),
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
    );
  }

  Widget _buildAdoptPetItem(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(15),
      padding: EdgeInsets.all(15),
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
          Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: NetworkImage('https://picsum.photos/200/200?random=110'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('可爱小猫寻找新家', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text('年龄：3个月', style: TextStyle(fontSize: 14, color: Colors.grey)),
                    SizedBox(height: 5),
                    Text('地点：北京市海淀区', style: TextStyle(fontSize: 14, color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          Text('描述：活泼可爱，已接种疫苗，希望找一个有爱心的家庭', style: TextStyle(fontSize: 14)),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/adopt/detail');
                },
                child: Text('查看详情', style: TextStyle(fontSize: 14)),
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
    );
  }
}