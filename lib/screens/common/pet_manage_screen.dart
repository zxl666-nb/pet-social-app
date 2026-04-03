import 'package:flutter/material.dart';

class PetManageScreen extends StatefulWidget {
  const PetManageScreen({super.key});

  @override
  _PetManageScreenState createState() => _PetManageScreenState();
}

class _PetManageScreenState extends State<PetManageScreen> {
  List<Pet> pets = [
    Pet(
      id: '1',
      name: '旺财',
      breed: '金毛',
      age: '2岁',
      gender: '公',
      avatar: 'https://picsum.photos/200/200?random=2',
    ),
    Pet(
      id: '2',
      name: '咪咪',
      breed: '英短',
      age: '1岁',
      gender: '母',
      avatar: 'https://picsum.photos/200/200?random=3',
    ),
  ];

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
                    child: Text('宠物管理', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.add),
                  onPressed: () {
                    // 跳转到添加宠物页面
                  },
                ),
              ],
            ),
          ),
          // 宠物列表
          Expanded(
            child: pets.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    itemCount: pets.length,
                    itemBuilder: (context, index) {
                      return _buildPetItem(pets[index], index);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.pets, size: 80, color: Colors.grey.shade300),
          SizedBox(height: 16),
          Text('还没有添加宠物', style: TextStyle(fontSize: 16, color: Colors.grey)),
          SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              // 跳转到添加宠物页面
            },
            child: Text('添加宠物', style: TextStyle(fontSize: 16, color: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFFF6B81),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPetItem(Pet pet, int index) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(pet.avatar),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(pet.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text('${pet.breed} · ${pet.age} · ${pet.gender}', style: TextStyle(fontSize: 14, color: Colors.grey)),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.edit, color: Colors.blue),
                onPressed: () {
                  // 跳转到编辑宠物页面
                },
              ),
              IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  // 弹出确认删除弹窗
                  _showDeleteDialog(pet.id, index);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(String petId, int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('确认删除'),
          content: Text('确定要删除该宠物吗？'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('取消'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  pets.removeAt(index);
                });
              },
              child: Text('确定', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}

class Pet {
  String id;
  String name;
  String breed;
  String age;
  String gender;
  String avatar;

  Pet({
    required this.id,
    required this.name,
    required this.breed,
    required this.age,
    required this.gender,
    required this.avatar,
  });
}
